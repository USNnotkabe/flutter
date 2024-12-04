
package com.mycompany.classmaindef;

public class Supply {
   private String supplyID;
    private String supplyName;
    private String supplyDescription;
    private double itemPrice;
    private String purchaseDate; 

    public Supply(String supplyID, String supplyName, String supplyDescription, double itemPrice, String purchaseDate) {
        this.supplyID = supplyID;
        this.supplyName = supplyName;
        this.supplyDescription = supplyDescription;
        this.itemPrice = itemPrice;
        this.purchaseDate = purchaseDate;
    }

      public String stockDuration() {
        
        int years = 3; 
        int months = 6; 
        return years + " years and " + months + " months";
    }
      
       public String getSupplyID() {
        return supplyID;
    }

    public String getSupplyName() {
        return supplyName;
    }

    public String getSupplyDescription() {
        return supplyDescription;
    }

    public double getItemPrice() {
        return itemPrice;
    }

    public String getPurchaseDate() {
        return purchaseDate;
    }
}

