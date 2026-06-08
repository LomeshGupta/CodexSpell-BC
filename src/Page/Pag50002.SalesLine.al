page 81004 "Sales Line Staging API"
{
    PageType = API;
    SourceTable = "Sales staging Line";
    APIPublisher = 'velvotix';
    APIGroup = 'salesstaging';
    APIVersion = 'v2.0';
    EntityName = 'line';
    EntitySetName = 'lines';
    DelayedInsert = true;
    SourceTableView = where("Document Type" = filter(Order));

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                // =====================
                // SYSTEM / KEYS
                // =====================
                field("DocumentType"; Rec."Document Type")
                {
                    Editable = false;
                }

                field("DocumentNo"; Rec."Document No.")
                {
                }

                field(lineNo; Rec."Line No.")
                {
                }

                field(createdDateTime; Rec."Created Date-Time")
                {
                    Editable = false;
                }

                // =====================
                // TYPE & ITEM
                // =====================
                field(type; Rec.Type)
                {
                }

                field(no; Rec."No.")
                {
                }

                // =====================
                // DESCRIPTION
                // =====================
                field(description; Rec.Description)
                {
                }

                field(description2; Rec."Description 2")
                {
                }

                // =====================
                // QUANTITY & UOM
                // =====================
                field(quantity; Rec.Quantity)
                {
                }

                field(unitOfMeasureCode; Rec."Unit of Measure Code")
                {
                }

                // =====================
                // PRICING
                // =====================
                field(unitPrice; Rec."Unit Price")
                {
                }

                field(lineDiscountPercent; Rec."Line Discount %")
                {
                }

                field(lineAmount; Rec."Line Amount")
                {
                    Editable = false;
                }

                // =====================
                // VAT / TAX
                // =====================
                field(vatProdPostingGroup; Rec."VAT Prod. Posting Group")
                {
                }

                field(vatPercent; Rec."VAT %")
                {
                    Editable = false;
                }

                field(vatBaseAmount; Rec."VAT Base Amount")
                {
                    Editable = false;
                }

                field(vatAmount; Rec."VAT Amount")
                {
                    Editable = false;
                }

                // =====================
                // POSTING GROUPS
                // =====================
                field(genProdPostingGroup; Rec."Gen. Prod. Posting Group")
                {
                }

                field(inventoryPostingGroup; Rec."Inventory Posting Group")
                {
                }
            }
        }
    }
}