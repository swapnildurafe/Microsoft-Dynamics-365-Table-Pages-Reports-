namespace ALProject.ALProject;
using System.Visualization;

page 50125 "Chicken Management Role Centre"
{
    ApplicationArea = All;
    Caption = 'Chicken Management Role Centre';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            part(HeadlineOrderProcessor; "Headline RC Order Processor")
            {
                ApplicationArea = All;
            }
            part(MyChickens; "Chicken List")
            {
                ApplicationArea = All;
            }
            part(O365Activities; "O365 Activities")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Sections)
        {
            group(MasterData)
            {
                Caption = 'Master Data';
                Image = RegisteredDocs;

                action(ChickenList)
                {
                    Caption = 'Chicken List';
                    ApplicationArea = All;
                    RunObject = page "Chicken List";
                }
                action(ChickenTypes)
                {
                    Caption = 'Chicken Types';
                    ApplicationArea = All;
                    RunObject = page "Chicken Types";
                }
            }

            group(Documents)
            {
                Caption = 'Documents';
                Image = List;

                action(EggProduction)
                {
                    Caption = 'Egg Production';
                    ApplicationArea = All;
                    RunObject = page "Egg Production List";
                }
                action(EggTypes)
                {
                    caption = 'Egg Types';
                    ApplicationArea = All;
                    RunObject = page "Egg Types";
                }
            }
        }

        area(Embedding)
        {
            action(eChickenList)
            {
                Caption = 'Chicken List';
                RunObject = page "Chicken List";
                ApplicationArea = All;
            }

            action(eChickenTypes)
            {
                Caption = 'Chicken Types';
                RunObject = page "Chicken Types";
                ApplicationArea = All;
            }

            action(eEggProduction)
            {
                Caption = 'Egg Production';
                RunObject = page "Egg Production List";
                ApplicationArea = All;
            }
            action(eEggTypes)
            {
                caption = 'Egg Types';
                RunObject = page "Egg Types";
                ApplicationArea = All;
            }
        }
    }
}
