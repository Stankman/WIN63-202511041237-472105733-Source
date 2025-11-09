package com.sulake.habbo.ui.widget.chooser.newusers
{
   import com.sulake.habbo.ui.widget.chooser.ChooserItem;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   
   public class NewUsersChooserTableObject implements ITableObject
   {
      
      private var _SafeStr_7525:ChooserItem;
      
      public function NewUsersChooserTableObject(param1:ChooserItem)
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
         return _SafeStr_7525.type + "-" + _SafeStr_7525.id;
      }
      
      public function getTableCell(param1:String) : TableCell
      {
         switch(param1)
         {
            case NewUsersView.COLUMN_USER_NAME:
               return new TableCell(TableCell._SafeStr_6606,_SafeStr_7525.name,false,true);
            case NewUsersView.COLUMN_TYPE:
               return new TableCell(TableCell._SafeStr_6606,"${new_user_chooser.usertype." + _SafeStr_7525.type + "}");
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
 * @identifier _SafeStr_6606 = "_-B1H"
 * @identifier _SafeStr_7525 = "_-v1E"
 */
