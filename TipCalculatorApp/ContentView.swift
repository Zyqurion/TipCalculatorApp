//
//  ContentView.swift
//  TipCalculatorApp
//
//  Created by Zy Burris on 2/2/26.
//

import SwiftUI

struct ContentView: View {
    @State private var billAmount: Double = 0
      @State private var tipPercentage: Double = 15
      @State private var numberOfPeople: Double = 1
      @State private var showResults: Bool = false
      @State private var currencyCode: String = "USD"

      let currencies = ["USD", "EUR"]

      var tipAmount: Double {
          billAmount * tipPercentage / 100
      }

      var totalAmount: Double {
          billAmount + tipAmount
      }

      var amountPerPerson: Double {
          totalAmount / max(numberOfPeople, 1)
      }

      var body: some View {
          VStack(spacing: 20) {

              Text("Tip Calculator")
                  .font(.largeTitle)
                  .fontWeight(.bold)

              Picker("Currency", selection: $currencyCode) {
                  ForEach(currencies, id: \.self) { currency in
                      Text(currency)
                  }
              }
              .pickerStyle(SegmentedPickerStyle())
              .padding(.horizontal)

              VStack(alignment: .leading) {
                  Text("Bill Amount: \(billAmount, format: .currency(code: currencyCode))")
                  Slider(value: $billAmount, in: 0...500, step: 1)
              }
              .padding()

              VStack(alignment: .leading) {
                  Text("Tip Percentage: \(Int(tipPercentage))%")
                  Slider(value: $tipPercentage, in: 0...30, step: 1)
              }
              .padding()

              VStack(alignment: .leading) {
                  Text("Number of People: \(Int(numberOfPeople))")
                  Slider(value: $numberOfPeople, in: 1...20, step: 1)
              }
              .padding()

              if showResults {
                  VStack(spacing: 10) {
                      Text("Tip: \(tipAmount, format: .currency(code: currencyCode))")
                      Text("Total: \(totalAmount, format: .currency(code: currencyCode))")
                      Text("Per Person: \(amountPerPerson, format: .currency(code: currencyCode))")
                  }
                  .padding()
                  .background(Color(.systemGray6))
                  .cornerRadius(12)
                  .shadow(radius: 5)
              }

              Button(action: {
                  showResults.toggle()
              }) {
                  Text(showResults ? "Hide Results" : "Calculate")
                      .foregroundColor(.white)
                      .padding()
                      .frame(maxWidth: .infinity)
                      .background(showResults ? Color.red : Color.blue)
                      .cornerRadius(10)
              }
              .padding(.horizontal)

              Spacer()
          }
          .padding()
      }
  }

  #Preview {
      ContentView()
  }
#Preview {
    ContentView()
}
