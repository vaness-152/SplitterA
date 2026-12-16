//
//  ReceiptView.swift
//  SplitterA
//
//  Created by SHIN MIN  on 15/12/2025.
//

import Foundation
import SwiftUI

struct ReceiptView: View {
    let totalAmount: Double
    let numberOfPeople: Int
    let amountPerPerson: Double

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [AppColors.bgTop, AppColors.bgBottom],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 24) {
                Text("🧾 Receipt")
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(AppColors.primary)

                Text(Date(), style: .date)
                    .foregroundColor(.gray)

                aestheticCard {
                    VStack(spacing: 16) {
                        receiptRow(title: "Total", value: totalAmount)
                        receiptRow(title: "People", value: Double(numberOfPeople))
                        receiptRow(title: "Each Pays", value: amountPerPerson, bold: true)

                        Divider()

                        VStack(spacing: 8) {
                            Text("Scan to Pay")
                                .font(.headline)

                            Image("myQR") // make sure asset exists
                                .resizable()
                                .scaledToFit()
                                .frame(width: 180, height: 180)
                                .padding()
                                .background(Color.white)
                                .cornerRadius(16)
                        }
                    }
                }

                Text("Thank you for your payment 💖")
                    .font(.footnote)
                    .foregroundColor(.gray)

                Spacer()
            }
            .padding()
        }
    }
}
