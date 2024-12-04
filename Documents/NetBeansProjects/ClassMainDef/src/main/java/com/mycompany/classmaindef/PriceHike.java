
package com.mycompany.classmaindef;


public class PriceHike {
    private double currentPrice;
    private double updatedPrice;
    private String purchaseDate;
    
    public PriceHike(double currentPrice, String purchaseDate) {
        this.currentPrice = currentPrice;
        this.purchaseDate = purchaseDate;
        this.updatedPrice = 0; // Initialize
    }
     public void priceComputed(int yearsInStock) {
        int increaseCycles = yearsInStock / 3; // Every 3 years
        updatedPrice = currentPrice;
        for (int i = 0; i < increaseCycles; i++) {
            updatedPrice += updatedPrice * 0.10; // Add 10% each cycle
        }
    }

    // Getters for display
    public double getUpdatedPrice() {
        return updatedPrice;
    }
}
