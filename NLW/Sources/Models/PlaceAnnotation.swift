//
//  PlaceAnnotation.swift
//  NLW
//
//  Created by Matheus on 20/02/2026.
//
import MapKit
class PlaceAnnotation:NSObject,MKAnnotation{
    let title:String?
    let subtitle:String?
    let coordinate:CLLocationCoordinate2D
    
    init(place:Place) {
        self.title = place.title
        self.subtitle = place.description
        self.coordinate = CLLocationCoordinate2D(latitude:place.latitude,longitude:place.longitude)
    }
}
