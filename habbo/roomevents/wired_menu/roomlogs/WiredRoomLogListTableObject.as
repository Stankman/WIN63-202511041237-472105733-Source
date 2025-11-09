package com.sulake.habbo.roomevents.wired_menu.roomlogs
{
   import _SafePkg_1573.WiredLogEntry;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   
   public class WiredRoomLogListTableObject implements ITableObject
   {
      
      private static var COLOR_INFO:uint = 4607;
      
      private static var COLOR_WARN:uint = 11757568;
      
      private static var COLOR_ERROR:uint = 14362624;
      
      private static var COLOR_DEBUG:uint = 10158534;
      
      private static var COLORS:Array = [COLOR_INFO,COLOR_WARN,COLOR_ERROR,COLOR_DEBUG];
      
      private var _SafeStr_2452:WiredRoomLogListController;
      
      private var _SafeStr_6806:WiredLogEntry;
      
      public function WiredRoomLogListTableObject(param1:WiredRoomLogListController, param2:WiredLogEntry)
      {
         super();
         _SafeStr_2452 = param1;
         _SafeStr_6806 = param2;
      }
      
      public function get identifier() : String
      {
         return String(_SafeStr_6806.id);
      }
      
      public function getTableCell(param1:String) : TableCell
      {
         var _loc2_:int = int(COLORS[_SafeStr_6806.logLevel]);
         switch(param1)
         {
            case "timestamp":
               return new TableCell(TableCell._SafeStr_6606,_SafeStr_6806.timestampStr,false,true,null,null,false,null,_loc2_);
            case "source":
               return new TableCell(TableCell._SafeStr_6606,localize("wiredmenu.logs_overview.log_source." + _SafeStr_6806.logSource),false,false,null,null,false,null,_loc2_);
            case "level":
               return new TableCell(TableCell._SafeStr_6606,localize("wiredmenu.logs_overview.log_level." + _SafeStr_6806.logLevel),false,false,null,null,false,null,_loc2_);
            case "message":
               return new TableCell(TableCell._SafeStr_6606,_SafeStr_6806.logMessage,false,true,null,null,false,null,_loc2_);
            default:
               return null;
         }
      }
      
      private function localize(param1:String) : String
      {
         return localization.getLocalization(param1);
      }
      
      private function get localization() : _SafeCls_52
      {
         return _SafeStr_2452.localizationManager;
      }
      
      public function get element() : WiredLogEntry
      {
         return _SafeStr_6806;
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
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafePkg_1573 = "_-G2R"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_6606 = "_-B1H"
 * @identifier _SafeStr_6806 = "_-qs"
 */
