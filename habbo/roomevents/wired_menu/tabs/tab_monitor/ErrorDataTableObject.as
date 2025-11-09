package com.sulake.habbo.roomevents.wired_menu.tabs.tab_monitor
{
   import _SafePkg_218._SafeCls_2032;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   
   public class ErrorDataTableObject implements ITableObject
   {
      
      private var _SafeStr_10037:WiredMenuMonitorTab;
      
      private var _SafeStr_2158:_SafeCls_2032;
      
      private var _localization:_SafeCls_52;
      
      public function ErrorDataTableObject(param1:WiredMenuMonitorTab, param2:_SafeCls_2032, param3:_SafeCls_52)
      {
         super();
         _SafeStr_10037 = param1;
         _SafeStr_2158 = param2;
         _localization = param3;
      }
      
      private static function convertTimestamp(param1:Number) : String
      {
         var _loc2_:Date = new Date(param1);
         var _loc6_:int = _loc2_.fullYear;
         var _loc5_:int = _loc2_.month + 1;
         var _loc8_:int = _loc2_.date;
         var _loc3_:int = _loc2_.hours;
         var _loc7_:int = _loc2_.minutes;
         var _loc4_:int = _loc2_.seconds;
         return _loc6_ + "-" + addLeadingZero(_loc5_) + "-" + addLeadingZero(_loc8_) + " " + addLeadingZero(_loc3_) + ":" + addLeadingZero(_loc7_) + ":" + addLeadingZero(_loc4_);
      }
      
      private static function addLeadingZero(param1:int) : String
      {
         return param1 < 10 ? "0" + param1.toString() : param1.toString();
      }
      
      public function get data() : _SafeCls_2032
      {
         return _SafeStr_2158;
      }
      
      public function get identifier() : String
      {
         return String(_SafeStr_2158.errorId);
      }
      
      public function isPropertyUpdated(param1:String, param2:Object) : Boolean
      {
         var _loc3_:_SafeCls_2032 = (param2 as ErrorDataTableObject).data;
         switch(param1)
         {
            case WiredMenuMonitorTab._SafeStr_9628:
               return _SafeStr_2158.throwCount != _loc3_.throwCount;
            case WiredMenuMonitorTab.LOG_COLUMN_LATEST:
               return _SafeStr_2158.msSinceLastOccurrence != _loc3_.msSinceLastOccurrence;
            default:
               return false;
         }
      }
      
      public function isUpdated(param1:Object) : Boolean
      {
         var _loc2_:_SafeCls_2032 = (param1 as ErrorDataTableObject).data;
         return _SafeStr_2158.msSinceLastOccurrence != _loc2_.msSinceLastOccurrence || _SafeStr_2158.throwCount != _loc2_.throwCount;
      }
      
      public function onLinkClicked() : void
      {
         _SafeStr_10037.onErrorLinkClicked(_SafeStr_2158);
      }
      
      public function getTableCell(param1:String) : TableCell
      {
         switch(param1)
         {
            case WiredMenuMonitorTab.LOG_COLUMN_TYPE:
               return new TableCell(TableCell._SafeStr_8783,_SafeStr_2158.errorName,false,false,null,onLinkClicked);
            case WiredMenuMonitorTab._SafeStr_10099:
               return new TableCell(TableCell._SafeStr_6606,_SafeStr_2158.category);
            case WiredMenuMonitorTab._SafeStr_9628:
               return new TableCell(TableCell._SafeStr_6606,String(_SafeStr_2158.throwCount));
            case WiredMenuMonitorTab.LOG_COLUMN_LATEST:
               if(_SafeStr_2158.msSinceLastOccurrence < 0)
               {
                  return new TableCell(TableCell._SafeStr_6606,"/");
               }
               return new TableCell(TableCell._SafeStr_6606,FriendlyTime.getFriendlyTime(_localization,_SafeStr_2158.msSinceLastOccurrence / 1000,".ago",3),false,false,null,null,false,timestampString);
               break;
            default:
               return null;
         }
      }
      
      private function get timestampString() : String
      {
         var _loc1_:Number = new Date().time - _SafeStr_2158.msSinceLastOccurrence;
         _loc1_ -= _loc1_ % 1000;
         return convertTimestamp(_loc1_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_2032 = "_-X1e"
 * @identifier _SafePkg_218 = "_-Yj"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_6606 = "_-B1H"
 * @identifier _SafeStr_8783 = "_-K2e"
 * @identifier _SafeStr_9628 = "_-21q"
 * @identifier _SafeStr_10037 = "_-01t"
 * @identifier _SafeStr_10099 = "_-o17"
 */
