CREATE TABLE customer (
    Customer_id TEXT,  /* no type on the canvas */
    Name TEXT,  /* no type on the canvas */
    Contact_info TEXT,  /* no type on the canvas */
    address TEXT,  /* no type on the canvas */
    SignedIn TEXT,  /* no type on the canvas */
    PRIMARY KEY (Customer_id)
);

CREATE TABLE Product (
    Product_id TEXT,  /* no type on the canvas */
    Customer_id TEXT,  /* no type on the canvas */
    Quantity TEXT,  /* no type on the canvas */
    Price TEXT,  /* no type on the canvas */
    Catelog TEXT,  /* no type on the canvas */
    Seller_id TEXT,  /* no type on the canvas */
    PRIMARY KEY (Product_id)
);

CREATE TABLE Seller (
    Seller_id TEXT,  /* no type on the canvas */
    Product_id TEXT,  /* no type on the canvas */
    Stock TEXT,  /* no type on the canvas */
    PRIMARY KEY (Seller_id)
);

CREATE TABLE "Order" (
    Order_id TEXT,  /* no type on the canvas */
    Location TEXT,  /* no type on the canvas */
    Region TEXT,  /* no type on the canvas */
    TImePlaced TEXT,  /* no type on the canvas */
    Customer_id TEXT,  /* no type on the canvas */
    PRIMARY KEY (Order_id)
);

CREATE TABLE Sale (
    Order_id TEXT,  /* no type on the canvas */
    Amoount TEXT  /* no type on the canvas */
);

ALTER TABLE customer
    ADD FOREIGN KEY (Customer_id) REFERENCES "Order" (Order_id);

ALTER TABLE Product
    ADD FOREIGN KEY (Customer_id) REFERENCES customer (Customer_id);

ALTER TABLE Product
    ADD FOREIGN KEY (Seller_id) REFERENCES Seller (Seller_id);

ALTER TABLE Sale
    ADD FOREIGN KEY (Order_id) REFERENCES "Order" (Order_id);
