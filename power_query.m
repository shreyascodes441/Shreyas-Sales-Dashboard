// Home > Get Data > Blank Query > Advanced Editor. Paste, then edit the path.
let
    Source = Csv.Document(File.Contents("C:\path\to\data\superstore_sales.csv"),
             [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(Headers, {
        {"Row ID", Int64.Type}, {"Order Date", type date}, {"Ship Date", type date},
        {"Sales", type number}, {"Quantity", Int64.Type},
        {"Discount", type number}, {"Profit", type number}})
in
    Typed
