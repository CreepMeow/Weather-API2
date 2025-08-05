//
//  MainViewController.swift
//  weather API
//
//  Created by imac-3282 on 2025/7/30.
//

import UIKit

class MainViewController: UIViewController {
    
    // MARK: - IBOutlet
    @IBOutlet weak var DistrictPickerView: UIPickerView!
    @IBOutlet weak var CityPickerView: UIPickerView!
    @IBOutlet weak var btnData: UIButton!
    // MARK: - Proprtty
    let Cities = ["臺北市", "臺中市", "高雄市"]
    let TaichungDistricts = ["北屯區", "西屯區", "北區", "南屯區", "西區", "東區", "中區", "南區", "和平區", "太甲區", "大安區", "外埔區", "后里區", "清水區", "東勢區", "神岡區", "龍井區", "石岡區", "豐原區", "梧棲區", "新社區", "沙鹿區", "大雅區", "潭子區", "大肚區", "太平區", "烏日區", "大里區", "霧峰區"]
    
    var selectedCity: String?
    var selectedDistrict: String?
    // MARK: - LifeCycle
    override func viewDidLoad() {
            super.viewDidLoad()
            CityPickerView.delegate = self
            CityPickerView.dataSource = self
            DistrictPickerView.delegate = self
            DistrictPickerView.dataSource = self
            DistrictPickerView.isHidden = true
        }
    // MARK: - UI Setting
    
    // MARK: - IBAcion
    @IBAction func Confirm(_ sender: Any) {
        if let city = selectedCity, let district = selectedDistrict {
        print("選擇城市：\(city)，地區：\(district)")
        let areaVC = SecondViewController(nibName: "SecondViewController", bundle: nil)
        areaVC.selectedArea = district
        self.present(areaVC, animated: true, completion: nil)
                }
            }
    // MARK: - Function
    
}
// MARK: - Extexsions
extension MainViewController: UIPickerViewDelegate, UIPickerViewDataSource {
    func numberOfComponents(in pickerView: UIPickerView) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerView == CityPickerView {
            return Cities.count
        } else {
            return selectedCity == "臺中市" ? TaichungDistricts.count : 0
        }
    }

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        if pickerView == CityPickerView {
            return Cities[row]
        } else {
            return TaichungDistricts[row]
        }
    }

    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if pickerView == CityPickerView {
            selectedCity = Cities[row]
            if selectedCity == "臺中市" {
                DistrictPickerView.isHidden = false
                selectedDistrict = TaichungDistricts.first
                DistrictPickerView.reloadAllComponents()
            } else {
                DistrictPickerView.isHidden = true
                selectedDistrict = nil
            }
        } else if pickerView == DistrictPickerView {
            selectedDistrict = TaichungDistricts[row]
        }
    }
}

