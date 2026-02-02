//
//  ViewController.swift
//  AllTillNow
//
//  Created by Vinay Goud Mothkula on 2/1/26.
//

import UIKit

class MovieListVC: UIViewController, UITableViewDelegate, UITableViewDataSource {
   
    @IBOutlet weak var movieListTableView: UITableView!
    var movieList: [MovieDetails]? = []
    var newmovieList : [NewMovieDetails]? = []
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        navigationItem.title = "Movies"
        movieListTableView.delegate = self
        movieListTableView.dataSource = self
        movieList = MovieDetails.getMockData()
        newmovieList = NewMovieDetails.getMockData()
    }
    func numberOfSections(in tableView: UITableView) -> Int {
        2
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0{
            return movieList?.count ?? 0
        }
        else{
            return newmovieList?.count ?? 0
        }
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 0{
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "movieListTVCell", for: indexPath) as! movieListTVCell
            let selectedMovie = movieList?[indexPath.row] ?? MovieDetails()
            cell.sendData(selectedMovie)
            return cell
            
        }else{
            let secondCell = tableView.dequeueReusableCell(withIdentifier: "SecondMovieListTVCell") as! SecondMovieListTVCell
            let selectedMovie = newmovieList?[indexPath.row] ?? NewMovieDetails()
            secondCell.newScore.text = selectedMovie.movieScore
            secondCell.newMovieTitle.text = selectedMovie.movieName
            secondCell.newImage.image = UIImage(systemName: selectedMovie.movieImage ?? "")
            secondCell.newYear.text = selectedMovie.movieYear
            return secondCell
        }
    }
    
    
}

