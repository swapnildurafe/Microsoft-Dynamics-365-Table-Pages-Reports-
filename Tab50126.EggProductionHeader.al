table 50126 "Egg Production Header"
{
    Caption = 'Egg Production Header';
    DataClassification = CustomerContent;
    DataCaptionFields = "No.", "Document Date";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
        }
        field(2; "Document Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Date';
        }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
}
