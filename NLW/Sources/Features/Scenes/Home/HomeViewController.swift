//
//  HomeViewController.swift
//  NLW
//
//  Created by Matheus on 20/02/2026.
//

import Foundation
import UIKit
import MapKit

class HomeViewController: UIViewController {
    // MARK: - Properties
    private var places: [Place] = []
    private let homeView = HomeView()
    private let homeViewModel = HomeViewModel()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        // Setup view
        self.view = homeView
        homeView.mapView.delegate = self
        homeView.configureTableViewDelegate(self, dataSource: self)

        // Initial map region
        defineInitialLocation()

        // Bind view model updates
        homeViewModel.didUpdateCategories = { [weak self] in
            guard let self = self else { return }
            DispatchQueue.main.async {
                self.places = self.homeViewModel.places
                self.homeView.reloadTableViewData()
                self.addAnnotationsToMap()
            }
        }

        // Fetch initial data and setup filter buttons
        homeViewModel.fetchInitialData { [weak self] categories in
            guard let self = self else { return }
            DispatchQueue.main.async {
                self.homeView.updateFilterButtons(with: categories) { [weak self] selectedCategory in
                    self?.filterPlaces(by: selectedCategory)
                }
            }
        }
    }

    // MARK: - Private helpers
    private func defineInitialLocation() {
        let initialLocation = CLLocationCoordinate2D(latitude: -23.5505, longitude: -46.6333)
        let region = MKCoordinateRegion(
            center: initialLocation,
            span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
        )
        homeView.mapView.setRegion(region, animated: false)
    }

    private func addAnnotationsToMap() {
        // Remove existing annotations (except user location)
        let existing = homeView.mapView.annotations.filter { !($0 is MKUserLocation) }
        homeView.mapView.removeAnnotations(existing)

        // Create annotations from places if possible
        let newAnnotations: [MKAnnotation] = places.compactMap { place in
            // Assuming there is a PlaceAnnotation type that conforms to MKAnnotation
            // and that Place contains coordinate information (latitude/longitude)
            if let annotation = PlaceAnnotation(place: place) as? MKAnnotation {
                return annotation
            }
            return nil
        }
        homeView.mapView.addAnnotations(newAnnotations)

        // Optionally center on first place
        if let first = newAnnotations.first {
            let region = MKCoordinateRegion(
                center: first.coordinate,
                span: MKCoordinateSpan(latitudeDelta: 0.5, longitudeDelta: 0.5)
            )
            homeView.mapView.setRegion(region, animated: true)
        }
    }

    private func filterPlaces(by category: Category) {
        let currentCenter = homeView.mapView.region.center
        homeViewModel.fetchPlaces(for: category.id, userLocation: currentCenter)
    }
}

// MARK: - UITableViewDelegate & UITableViewDataSource
extension HomeViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return places.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let identifier = PlaceTableViewCell.identifier
        guard let cell = tableView.dequeueReusableCell(withIdentifier: identifier, for: indexPath) as? PlaceTableViewCell else {
            return UITableViewCell()
        }
        cell.configure(with: places[indexPath.row])
        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 120
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
}

// MARK: - MKMapViewDelegate
extension HomeViewController: MKMapViewDelegate {
    func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
        // Don't customize the user location annotation
        if annotation is MKUserLocation { return nil }

        let identifier = "CustomPin"
        var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: identifier) as? MKAnnotationView

        if annotationView == nil {
            annotationView = MKAnnotationView(annotation: annotation, reuseIdentifier: identifier)
            annotationView?.canShowCallout = true
            annotationView?.rightCalloutAccessoryView = UIButton(type: .detailDisclosure)
        } else {
            annotationView?.annotation = annotation
        }

        if let pinImage = UIImage(named: "mapIcon") {
            annotationView?.image = pinImage
            annotationView?.frame.size = CGSize(width: 28, height: 32)
        }

        return annotationView
    }
    func mapView(_ mapView: MKMapView, annotationView view: MKAnnotationView, calloutAccessoryControlTapped control: UIControl) {
        guard let annotation = view.annotation as? PlaceAnnotation else { return }
    }
}

