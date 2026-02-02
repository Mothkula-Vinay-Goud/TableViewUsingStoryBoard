//
//  MovieDetails.swift
//  AllTillNow
//
//  Created by Vinay Goud Mothkula on 2/1/26.
//

import Foundation

struct MovieDetails{
    var movieName: String?
    var movieScore: String?
    var movieYear: String?
    var movieImage: String?
    static func getMockData()->[MovieDetails]{
        let obj1 = MovieDetails(movieName: "Bahubali", movieScore: "2500",movieYear: "2018", movieImage: "movieclapper")
        let obj2 = MovieDetails(movieName: "RRR", movieScore: "3500",movieYear: "2022", movieImage: "movieclapper.fill")
        let obj3 = MovieDetails(movieName: "MagaDheera", movieScore: "500",movieYear: "2015", movieImage: "movieclapper")
        return [obj1,obj2,obj3]
    }
}
struct NewMovieDetails{
    var movieName: String?
    var movieScore: String?
    var movieYear: String?
    var movieImage: String?
    static func getMockData()->[NewMovieDetails]{
        let obj4 = NewMovieDetails(movieName: "Bahubali", movieScore: "2500",movieYear: "2018", movieImage: "movieclapper")
        let obj5 = NewMovieDetails(movieName: "RRR", movieScore: "3500",movieYear: "2022", movieImage: "movieclapper.fill")
        let obj6 = NewMovieDetails(movieName: "MagaDheera", movieScore: "500",movieYear: "2015", movieImage: "movieclapper")
        return [obj4,obj5,obj6]
    }
}
