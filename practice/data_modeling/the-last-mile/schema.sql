CREATE TABLE "Order" (
    Order_id TEXT,  /* no type on the canvas */
    Date TEXT,  /* no type on the canvas */
    time TEXT,  /* no type on the canvas */
    Quantity TEXT,  /* no type on the canvas */
    Amount TEXT,  /* no type on the canvas */
    Shipped_Status TEXT,  /* no type on the canvas */
    Status TEXT,  /* no type on the canvas */
    Delivery_id TEXT,  /* no type on the canvas */
    Customer_id TEXT,  /* no type on the canvas */
    shipent_id TEXT,  /* no type on the canvas */
    PRIMARY KEY (Order_id, shipent_id)
);

CREATE TABLE new_table (
);

CREATE TABLE Package_2 (
    Shipment_id TEXT,  /* no type on the canvas */
    Order_id TEXT,  /* no type on the canvas */
    Tracking_No TEXT  /* no type on the canvas */
);

CREATE TABLE Packagescan (
    Scan_id TEXT,  /* no type on the canvas */
    Shipment_id TEXT,  /* no type on the canvas */
    Event TEXT,  /* no type on the canvas */
    Time TEXT,  /* no type on the canvas */
    PRIMARY KEY (Scan_id)
);

ALTER TABLE Package_2
    ADD FOREIGN KEY (Shipment_id) REFERENCES "Order" (shipent_id);

ALTER TABLE Package_2
    ADD FOREIGN KEY (Shipment_id) REFERENCES Packagescan (Shipment_id);
