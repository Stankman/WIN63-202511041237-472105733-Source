package com.sulake.habbo.help.reportstatus
{
   import _SafePkg_1424._SafeCls_1995;
   import com.sulake.habbo.help.MyReportStatus;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   import flash.globalization.DateTimeFormatter;
   
   public class ReportStatusTableObject implements ITableObject
   {
      
      private var _myReportStatus:MyReportStatus;
      
      private var _SafeStr_2512:_SafeCls_1995;
      
      private var _SafeStr_8460:DateTimeFormatter;
      
      private var _SafeStr_8992:Object;
      
      public function ReportStatusTableObject(param1:MyReportStatus, param2:_SafeCls_1995)
      {
         super();
         _myReportStatus = param1;
         _SafeStr_2512 = param2;
         _SafeStr_8460 = new DateTimeFormatter("i-default");
         _SafeStr_8460.setDateTimePattern("dd/MM/yyyy");
         _SafeStr_8992 = getReportedUserDeleted(_SafeStr_2512.reportedAccountName);
      }
      
      public function get identifier() : String
      {
         return String(_SafeStr_2512.id);
      }
      
      public function isPropertyUpdated(param1:String, param2:Object) : Boolean
      {
         return true;
      }
      
      public function isUpdated(param1:Object) : Boolean
      {
         return true;
      }
      
      public function getTableCell(param1:String) : TableCell
      {
         var _loc2_:String = null;
         switch(param1)
         {
            case MyReportStatus.COLUMN_REPORT_DATE:
               _loc2_ = _SafeStr_8460.format(new Date(_SafeStr_2512.creationTime));
               return new TableCell(TableCell._SafeStr_6606,_loc2_);
            case MyReportStatus.COLUMN_REPORTED_ACCOUNT:
               return new TableCell(TableCell._SafeStr_6606,_SafeStr_8992.userName,false,false,null,null,false,null,_SafeStr_8992.textColor);
            case MyReportStatus.COLUMN_REASON:
               return new TableCell(TableCell._SafeStr_6606,_myReportStatus.localize("help.cfh.topic." + _SafeStr_2512.userCategory));
            case MyReportStatus.COLUMN_APPEAL_STATUS:
               var _loc3_:TableCell = new TableCell(TableCell._SafeStr_6606,statusText);
               if(!_SafeStr_8992.deleted)
               {
                  null.setExtraBtn("icons_info_grey",onExtraClick);
               }
               return null;
            default:
               return null;
         }
      }
      
      private function onExtraClick() : void
      {
         _myReportStatus.clickInfoButton(this);
      }
      
      private function get statusText() : String
      {
         var _loc1_:String = null;
         switch(_SafeStr_2512.appealStatus)
         {
            case _SafeCls_1995._SafeStr_3931:
               _loc1_ = "report.status.state.decided";
               break;
            case _SafeCls_1995._SafeStr_3815:
               _loc1_ = "report.status.state.pending";
               break;
            default:
               _loc1_ = "report.status.state.appealed";
         }
         return _myReportStatus.localize(_loc1_);
      }
      
      private function getReportedUserDeleted(param1:String) : Object
      {
         var _loc2_:Boolean = param1 == null || param1 == "";
         var _loc4_:String = _loc2_ ? _myReportStatus.localize("report.status.deleted","Deleted") : param1;
         var _loc3_:int = _loc2_ ? 13762560 : 0;
         return {
            "deleted":_loc2_,
            "userName":_loc4_,
            "textColor":_loc3_
         };
      }
      
      public function get message() : _SafeCls_1995
      {
         return _SafeStr_2512;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1995 = "_-fm"
 * @identifier _SafePkg_1424 = "_-t1y"
 * @identifier _SafeStr_2512 = "_-zR"
 * @identifier _SafeStr_3815 = "_-I2t"
 * @identifier _SafeStr_3931 = "_-1O"
 * @identifier _SafeStr_6606 = "_-B1H"
 * @identifier _SafeStr_8460 = "_-S1f"
 * @identifier _SafeStr_8992 = "_-K5"
 */
