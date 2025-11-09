package com.sulake.habbo.ui.widget.chooser.newfurni
{
   import com.sulake.habbo.ui.widget.chooser.ChooserItem;
   import com.sulake.habbo.utils._SafeCls_6145;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   
   public class NewFurniChooserTableObject implements ITableObject
   {
      
      private var _SafeStr_7525:ChooserItem;
      
      public function NewFurniChooserTableObject(param1:ChooserItem)
      {
         super();
         _SafeStr_7525 = param1;
      }
      
      public function get chooserItem() : ChooserItem
      {
         return _SafeStr_7525;
      }
      
      public function get identifier() : String
      {
         return _SafeStr_7525.category + "-" + _SafeStr_7525.id;
      }
      
      public function getTableCell(param1:String) : TableCell
      {
         switch(param1)
         {
            case NewFurniView.COLUMN_FURNI_NAME:
               return new TableCell(TableCell._SafeStr_6606,_SafeStr_7525.name,false,true);
            case NewFurniView.COLUMN_FURNI_OWNER:
               if(_SafeStr_7525.owner == null || _SafeCls_6145.isBuilderClubId(_SafeStr_7525.id))
               {
                  return new TableCell(TableCell._SafeStr_6606,"-");
               }
               return new TableCell(TableCell._SafeStr_6606,_SafeStr_7525.owner,false,true);
               break;
            case NewFurniView.COLUMN_ID:
               return new TableCell(TableCell._SafeStr_6606,_SafeStr_7525.id + "",false,true);
            default:
               return null;
         }
      }
      
      public function isPropertyUpdated(param1:String, param2:Object) : Boolean
      {
         return false;
      }
      
      public function isUpdated(param1:Object) : Boolean
      {
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6145 = "_-gQ"
 * @identifier _SafeStr_6606 = "_-B1H"
 * @identifier _SafeStr_7525 = "_-v1E"
 */
