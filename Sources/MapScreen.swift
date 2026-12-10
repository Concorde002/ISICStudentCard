import SwiftUI
import MapKit

// MARK: - Pin model

struct MapPin: Identifiable {
    let id = UUID()
    let coordinate: CLLocationCoordinate2D
    let color: UIColor
    let symbol: String?
    var isCluster: Bool = false
    var clusterCount: Int = 3
    var selected: Bool = false
}

enum PraguePins {
    static let purple = UIColor(red: 0.45, green: 0.32, blue: 0.85, alpha: 1)
    static let teal = UIColor(red: 0.271, green: 0.702, blue: 0.651, alpha: 1)
    static let all: [MapPin] = [
        MapPin(coordinate: .init(latitude: 50.0875, longitude: 14.4210),
               color: purple, symbol: "graduationcap.fill", selected: true),
        MapPin(coordinate: .init(latitude: 50.0932, longitude: 14.4168),
               color: purple, symbol: "graduationcap.fill"),
        MapPin(coordinate: .init(latitude: 50.0901, longitude: 14.4295),
               color: .systemRed, symbol: "theatermasks.fill"),
        MapPin(coordinate: .init(latitude: 50.0842, longitude: 14.4250),
               color: .systemOrange, symbol: "figure.run"),
        MapPin(coordinate: .init(latitude: 50.0915, longitude: 14.4090),
               color: .systemGreen, symbol: "building.columns.fill"),
        MapPin(coordinate: .init(latitude: 50.0828, longitude: 14.4180),
               color: purple, symbol: "bed.double.fill"),
        MapPin(coordinate: .init(latitude: 50.0889, longitude: 14.4120),
               color: teal, symbol: nil, isCluster: true, clusterCount: 3)
    ]
}

// MARK: - Custom annotation view

final class SymbolPinAnnotation: NSObject, MKAnnotation {
    let pin: MapPin
    init(pin: MapPin) {
        self.pin = pin
    }
    var coordinate: CLLocationCoordinate2D { pin.coordinate }
}

/// Map pin: a colored circle with an SF symbol (or a count for clusters)
/// and a small pointer triangle below. Uses plain frames (no Auto Layout)
/// so MapKit gets a deterministic size.
final class SymbolPinView: MKAnnotationView {
    private let circle = UIView()
    private let symbolImage = UIImageView()
    private let label = UILabel()
    private let triangleView = UIView()
    private let pin: MapPin
    private let diameter: CGFloat
    private let triangleSize: CGFloat = 10

    var preferredSize: CGSize {
        CGSize(width: diameter + 6, height: diameter + triangleSize + 1)
    }

    init(pin: MapPin) {
        self.pin = pin
        self.diameter = pin.isCluster ? 40 : 34
        super.init(annotation: nil, reuseIdentifier: nil)
        frame = CGRect(origin: .zero, size: preferredSize)
        backgroundColor = .clear

        // Pointer triangle.
        let shape = CAShapeLayer()
        let path = UIBezierPath()
        path.move(to: .zero)
        path.addLine(to: CGPoint(x: triangleSize, y: 0))
        path.addLine(to: CGPoint(x: triangleSize / 2, y: triangleSize))
        path.close()
        shape.path = path.cgPath
        shape.fillColor = pin.color.cgColor
        triangleView.layer.addSublayer(shape)
        addSubview(triangleView)

        // Circle.
        circle.backgroundColor = pin.color
        circle.layer.cornerRadius = diameter / 2
        circle.layer.borderWidth = pin.selected ? 3 : 0
        circle.layer.borderColor = UIColor.white.cgColor
        circle.layer.shadowColor = UIColor.black.cgColor
        circle.layer.shadowOpacity = 0.25
        circle.layer.shadowRadius = 4
        circle.layer.shadowOffset = CGSize(width: 0, height: 2)
        addSubview(circle)

        if pin.isCluster {
            label.text = String(pin.clusterCount)
            label.font = .systemFont(ofSize: 15, weight: .bold)
            label.textColor = .white
            label.textAlignment = .center
            circle.addSubview(label)
        } else if let symbol = pin.symbol {
            symbolImage.image = UIImage(systemName: symbol)
            symbolImage.tintColor = .white
            circle.addSubview(symbolImage)
        }
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        let width = bounds.width
        circle.frame = CGRect(x: (width - diameter) / 2, y: 0, width: diameter, height: diameter)
        let iconSize = diameter * 0.5
        symbolImage.frame = CGRect(x: (diameter - iconSize) / 2, y: (diameter - iconSize) / 2,
                                   width: iconSize, height: iconSize)
        let labelSize = diameter - 10
        label.frame = CGRect(x: (diameter - labelSize) / 2, y: (diameter - labelSize) / 2,
                             width: labelSize, height: labelSize)
        triangleView.frame = CGRect(x: (width - triangleSize) / 2, y: diameter + 1,
                                    width: triangleSize, height: triangleSize)
        triangleView.layer.sublayers?.first?.frame = triangleView.bounds
    }
}

// MARK: - Map view wrapper

final class PragueMapCoordinator: NSObject, MKMapViewDelegate {
    let map: MKMapView

    override init() {
        let region = MKCoordinateRegion(
            center: .init(latitude: 50.0895, longitude: 14.4200),
            span: .init(latitudeDelta: 0.022, longitudeDelta: 0.028)
        )
        let mapView = MKMapView(frame: .zero)
        mapView.region = region
        mapView.showsCompass = false
        mapView.showsScale = true
        mapView.mapType = .mutedStandard
        map = mapView
        super.init()
        mapView.delegate = self

        for pin in PraguePins.all {
            mapView.addAnnotation(SymbolPinAnnotation(pin: pin))
        }
    }

    func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
        guard let pinAnnotation = annotation as? SymbolPinAnnotation else { return nil }
        let view = SymbolPinView(pin: pinAnnotation.pin)
        // Anchor the triangle tip to the coordinate.
        view.frame = CGRect(
            x: -view.bounds.width / 2,
            y: -view.bounds.height,
            width: view.bounds.width,
            height: view.bounds.height
        )
        return view
    }
}

struct PragueMapView: UIViewRepresentable {
    func makeCoordinator() -> PragueMapCoordinator {
        PragueMapCoordinator()
    }

    func makeUIView(context: Context) -> MKMapView {
        context.coordinator.map
    }

    func updateUIView(_ uiView: MKMapView, context: Context) {}
}

// MARK: - Screen

struct MapScreen: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            PragueMapView()
                .ignoresSafeArea()

            VStack(spacing: 0) {
                topBar
                Spacer()
                bottomSheet
            }
        }
    }

    private var topBar: some View {
        HStack(spacing: 10) {
            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(IsicTheme.textPrimary)
                    .frame(width: 38, height: 38)
                    .background(
                        Circle().fill(Color(uiColor: .systemBackground).opacity(0.95))
                    )
            }
            Spacer()
            HStack(spacing: 6) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 13))
                Text("Search discounts in Prague")
                    .font(.system(size: 13))
            }
            .foregroundStyle(IsicTheme.textSecondary)
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(
                Capsule().fill(Color(uiColor: .systemBackground).opacity(0.95))
            )
            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
    }

    private var bottomSheet: some View {
        VStack(spacing: 0) {
            Capsule()
                .fill(Color(uiColor: .secondaryLabel))
                .frame(width: 36, height: 5)
                .padding(.top, 10)

            HStack(spacing: 12) {
                OfferThumb(offer: SampleData.offers[0])
                VStack(alignment: .leading, spacing: 3) {
                    Text("Dobrovsky Books")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(IsicTheme.textPrimary)
                    Text("OC Billa labut'")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(IsicTheme.textSecondary)
                    Text("Na Poříčí 1068/23, Prague, Czechia")
                        .font(.system(size: 12))
                        .foregroundStyle(IsicTheme.textSecondary)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(IsicTheme.textSecondary)
            }
            .padding(.horizontal, 16)
            .padding(.top, 10)

            Button {} label: {
                HStack {
                    Image(systemName: "location.fill")
                    Text("Navigate")
                }
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 13)
                .background(
                    RoundedRectangle(cornerRadius: 13, style: .continuous)
                        .fill(IsicTheme.teal)
                )
            }
            .buttonStyle(.plain)
            .padding(.horizontal, 16)
            .padding(.bottom, 14)
        }
        .background(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .fill(Color(uiColor: .systemBackground))
        )
        .padding(.horizontal, 12)
    }
}
