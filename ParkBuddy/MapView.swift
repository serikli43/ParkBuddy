import SwiftUI
import MapKit

struct MapView: UIViewRepresentable {
    @Binding var coordinate: CLLocationCoordinate2D

    func makeUIView(context: Context) -> MKMapView {
        let mapView = MKMapView()
        mapView.delegate = context.coordinator

        let region = MKCoordinateRegion(
            center: coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01))
        mapView.setRegion(region, animated: false)

        let annotation = MKPointAnnotation()
        annotation.coordinate = coordinate
        annotation.title = "Geparktes Fahrzeug"
        mapView.addAnnotation(annotation)
        mapView.showsUserLocation = true
        return mapView
    }

    func updateUIView(_ uiView: MKMapView, context: Context) {
        // Update Region nur wenn nötig (z.B. beim Parken)
        // Vermeide ständiges Zurücksetzen beim Timer
        if let firstAnnotation = uiView.annotations.first {
            uiView.removeAnnotation(firstAnnotation)
        }
        let annotation = MKPointAnnotation()
        annotation.coordinate = coordinate
        annotation.title = "Geparktes Fahrzeug"
        uiView.addAnnotation(annotation)
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, MKMapViewDelegate {
        var parent: MapView
        init(_ parent: MapView) {
            self.parent = parent
        }
    }
}
