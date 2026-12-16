//
//  ContentView.swift
//  SplitterA
//
//  Created by SHIN MIN  on 15/12/2025.
//

import SwiftUI
import UIKit

// MARK: - Color Palette
struct AppColors {
    static let bgTop = Color(red: 0.95, green: 0.94, blue: 1.00)
    static let bgBottom = Color(red: 0.90, green: 0.97, blue: 0.95)

    static let primary = Color(red: 0.55, green: 0.50, blue: 0.85)
    static let accent = Color(red: 0.35, green: 0.70, blue: 0.65)
    static let highlight = Color(red: 0.98, green: 0.75, blue: 0.80)

    static let card = Color.white
    static let textSecondary = Color.gray
}

// MARK: - Content View
struct ContentView: View {
    @State private var totalAmount: String = ""
    @State private var numberOfPeople: Int = 1
    @State private var showReceipt = false

    var amountPerPerson: Double {
        let total = Double(totalAmount) ?? 0
        return numberOfPeople > 0 ? total / Double(numberOfPeople) : 0
    }

    // ✅ FIX: extracted gradient logic (prevents compiler error)
    var buttonBackground: LinearGradient {
        if (Double(totalAmount) ?? 0) > 0 {
            return LinearGradient(
                colors: [AppColors.primary, AppColors.highlight],
                startPoint: .leading,
                endPoint: .trailing
            )
        } else {
            return LinearGradient(
                colors: [Color.gray, Color.gray],
                startPoint: .leading,
                endPoint: .trailing
            )
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [AppColors.bgTop, AppColors.bgBottom],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 28) {

                        // Title
                        VStack(spacing: 6) {
                            Text("💸 Bill Splitter")
                                .font(.system(size: 34, weight: .bold))
                                .foregroundColor(AppColors.primary)

                            Text("Split expenses easily")
                                .font(.subheadline)
                                .foregroundColor(AppColors.textSecondary)
                        }

                        // Total Amount
                        aestheticCard {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Total Amount")
                                    .font(.headline)

                                TextField("Enter amount", text: $totalAmount)
                                    .keyboardType(.decimalPad)
                                    .padding()
                                    .background(Color(.systemGray6))
                                    .cornerRadius(14)
                            }
                        }

                        // Number of People
                        aestheticCard {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Number of People")
                                    .font(.headline)

                                Stepper(value: $numberOfPeople, in: 1...50) {
                                    Text("\(numberOfPeople) people")
                                }
                            }
                        }

                        // Result
                        aestheticCard {
                            VStack(spacing: 10) {
                                Text("Each person pays")
                                    .font(.subheadline)
                                    .foregroundColor(AppColors.textSecondary)

                                Text(formatCurrency(amountPerPerson))
                                    .font(.system(size: 44, weight: .bold))
                                    .foregroundColor(AppColors.accent)
                            }
                        }

                        // Button
                        Button {
                            impact()
                            showReceipt = true
                        } label: {
                            Text("Generate Receipt")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(buttonBackground)
                                .cornerRadius(18)
                                .shadow(radius: 5)
                        }
                        .disabled((Double(totalAmount) ?? 0) <= 0)
                    }
                    .padding()
                }
            }
            .navigationTitle("")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                NavigationLink(destination: SettingsView()) {
                    Image(systemName: "gearshape.fill")
                        .foregroundColor(AppColors.primary)
                }
            }
            .navigationDestination(isPresented: $showReceipt) {
                ReceiptView(
                    totalAmount: Double(totalAmount) ?? 0,
                    numberOfPeople: numberOfPeople,
                    amountPerPerson: amountPerPerson
                )
            }
        }
    }
}
func formatCurrency(_ value: Double) -> String {
    let formatter = NumberFormatter()
    formatter.numberStyle = .currency
    formatter.currencyCode = "THB"
    return formatter.string(from: NSNumber(value: value)) ?? "฿0.00"
}

func impact() {
    let generator = UIImpactFeedbackGenerator(style: .medium)
    generator.impactOccurred()
}

func aestheticCard<Content: View>(@ViewBuilder content: () -> Content) -> some View {
    content()
        .padding()
        .frame(maxWidth: .infinity)
        .background(AppColors.card)
        .cornerRadius(22)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
}

func receiptRow(title: String, value: Double, bold: Bool = false) -> some View {
    HStack {
        Text(title)
        Spacer()
        Text(formatCurrency(value))
            .fontWeight(bold ? .bold : .regular)
    }
}
