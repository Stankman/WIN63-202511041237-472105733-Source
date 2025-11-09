package com.sulake.habbo.help
{
   import _SafePkg_253._SafeCls_1091;
   import _SafePkg_1424._SafeCls_1423;
   import _SafePkg_1424._SafeCls_1995;
   import _SafePkg_374._SafeCls_684;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6225;
   import com.sulake.core.window.components._SafeCls_6022;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowLinkEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.help.reportstatus.ReportStatusTableObject;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableColumn;
   import com.sulake.habbo.window.utils.tableview.TableView;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.globalization.DateTimeFormatter;
   
   public class MyReportStatus implements _SafeCls_47
   {
      
      public static var COLUMN_REPORT_DATE:String = "report_date";
      
      public static var COLUMN_REPORTED_ACCOUNT:String = "account";
      
      public static var COLUMN_REASON:String = "reason";
      
      public static var COLUMN_APPEAL_STATUS:String = "appeal_status";
      
      private var _disposed:Boolean = false;
      
      private var _window:_SafeCls_5986;
      
      private var _habboHelp:HabboHelp;
      
      private var _SafeStr_7049:TableView;
      
      private var _shownObject:ReportStatusTableObject;
      
      private var _SafeStr_8039:Boolean;
      
      private var _SafeStr_6728:_SafeCls_6225;
      
      private var _SafeStr_8460:DateTimeFormatter;
      
      public function MyReportStatus(param1:HabboHelp)
      {
         super();
         _habboHelp = param1;
         _SafeStr_8460 = new DateTimeFormatter("i-default");
         _SafeStr_8460.setDateTimePattern("dd/MM/yyyy");
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_7049)
         {
            _SafeStr_7049.dispose();
            _SafeStr_7049 = null;
         }
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _shownObject = null;
         if(_SafeStr_6728)
         {
            _SafeStr_6728.dispose();
            _SafeStr_6728 = null;
         }
         _SafeStr_8039 = false;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function openWindow(param1:_SafeCls_1091) : void
      {
         dispose();
         _disposed = false;
         _window = _habboHelp.getXmlWindow("my_reports") as _SafeCls_5986;
         _SafeStr_6728 = _window.findChildByName("status_info_bubble") as _SafeCls_6225;
         _window.desktop.addChild(_SafeStr_6728);
         _SafeStr_6728.visible = false;
         appealButton.addEventListener("WME_CLICK",onClickAppeal);
         _window.center();
         _window.procedure = windowEventHandler;
         createTable();
         var _loc2_:_SafeCls_1423 = param1.getParser() as _SafeCls_1423;
         setTableObjects(_loc2_.messages);
      }
      
      public function createTable() : void
      {
         _SafeStr_7049 = new TableView(_habboHelp.windowManager,reportsTableContainer);
         var _loc1_:Array = [new TableColumn(COLUMN_REPORT_DATE,localize("report.status.col.report_date"),0.26,"left"),new TableColumn(COLUMN_REPORTED_ACCOUNT,localize("report.status.col.reported_account"),0.18,"left"),new TableColumn(COLUMN_REASON,localize("report.status.col.reason"),0.38,"left"),new TableColumn(COLUMN_APPEAL_STATUS,localize("report.status.col.appeal_status"),0.18,"left")];
         _SafeStr_7049.initialize(Vector.<TableColumn>(_loc1_),true,false);
         _SafeStr_7049.onRowHoveredCallback = onRowHover;
      }
      
      public function setTableObjects(param1:Vector.<_SafeCls_1995>) : void
      {
         var message:_SafeCls_1995;
         var messages:Vector.<_SafeCls_1995> = param1;
         var tableObjects:Vector.<ITableObject> = new Vector.<ITableObject>();
         messages.sort(function(param1:_SafeCls_1995, param2:_SafeCls_1995):int
         {
            if(param1.creationTime > param2.creationTime)
            {
               return -1;
            }
            if(param1.creationTime < param2.creationTime)
            {
               return 1;
            }
            return 0;
         });
         for each(message in messages)
         {
            tableObjects.push(new ReportStatusTableObject(this,message));
         }
         _SafeStr_7049.setObjects(tableObjects);
      }
      
      public function localize(param1:String, param2:String = null) : String
      {
         return _habboHelp.localization.getLocalization(param1,param2 ?? param1);
      }
      
      private function windowEventHandler(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(_disposed || !_window || param1.type != "WME_CLICK" || !param2)
         {
            return;
         }
         var _loc3_:* = param2.name;
         if("header_button_close" === _loc3_)
         {
            dispose();
         }
      }
      
      private function onRowHover(param1:ReportStatusTableObject) : void
      {
         if(param1 != null && _shownObject != param1 && _SafeStr_8039)
         {
            setFocusRow(param1);
         }
      }
      
      public function clickInfoButton(param1:ReportStatusTableObject) : void
      {
         _SafeStr_8039 = !_SafeStr_8039;
         setFocusRow(_SafeStr_8039 ? param1 : null);
      }
      
      private function setFocusRow(param1:ReportStatusTableObject) : void
      {
         if(param1 == _shownObject)
         {
            return;
         }
         _shownObject = param1;
         _SafeStr_6728.visible = _shownObject != null;
         if(_SafeStr_6728.visible)
         {
            refreshBubbleUI();
            relocateBubbleAndFocus();
         }
      }
      
      private function refreshBubbleUI() : void
      {
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc7_:String = null;
         var _loc4_:_SafeCls_1995 = _shownObject.message;
         var _loc6_:* = _loc4_.appealStatus != _SafeCls_1995._SafeStr_3931;
         var _loc5_:Boolean = _loc6_ ? _loc4_.appealResolutionTime != -1 : _loc4_.closeTime != -1;
         var _loc10_:String = _loc6_ ? (_loc5_ ? _SafeStr_8460.format(new Date(_loc4_.appealResolutionTime)) : "-") : (_loc5_ ? _SafeStr_8460.format(new Date(_loc4_.closeTime)) : "-");
         var _loc3_:String = _loc6_ ? "report.status.info.appealed" : "report.status.info.reported";
         if(_loc5_)
         {
            _loc8_ = _loc4_.sanctioned ? "report.status.info.action" : "report.status.info.no_action";
            actionDescText.text = localize(getActionExplanation(_loc4_.sanctioned,_loc4_.sanctionGivenByAutoModeration,_loc4_.appealStatus));
         }
         else
         {
            _loc8_ = "report.status.info.sanction_pending";
            actionDescText.text = "";
         }
         actionText.text = localize(_loc8_);
         createdKeyText.text = localize(_loc3_);
         var _loc1_:Number = _loc6_ ? _loc4_.appealCreationTime : _loc4_.creationTime;
         reportedDateText.text = _SafeStr_8460.format(new Date(_loc1_));
         decisionDateText.text = _loc10_;
         var _loc2_:Boolean = _loc4_.appealStatus == _SafeCls_1995._SafeStr_3931 && _loc5_ && !_loc4_.sanctioned;
         if(_loc2_)
         {
            appealButton.enable();
         }
         else
         {
            appealButton.disable();
         }
         if(_loc4_.sanctioned)
         {
            _loc9_ = _habboHelp.getProperty("zendesk.url");
            _loc7_ = _habboHelp.localization.getLocalizationWithParams("report.status.info.sanction_help","","url",_loc9_);
            sanctionInfoText.text = _loc7_;
            sanctionInfoText.initializeLinkStyle();
            sanctionInfoText.addEventListener("WE_LINK",onClickHtmlLink);
         }
         else
         {
            sanctionInfoText.text = "";
         }
      }
      
      private function onClickHtmlLink(param1:_SafeCls_5966) : void
      {
         var _loc2_:WindowLinkEvent = param1 as WindowLinkEvent;
         if(_loc2_ != null)
         {
            HabboWebTools.openWebPageAndMinimizeClient(_loc2_.link);
         }
      }
      
      private function onClickAppeal(param1:WindowMouseEvent) : void
      {
         if(_shownObject == null)
         {
            return;
         }
         _habboHelp.sendMessage(new _SafeCls_684(_shownObject.message.id));
         appealButton.disable();
      }
      
      private function getActionExplanation(param1:Boolean, param2:Boolean, param3:int) : String
      {
         if(param3 == _SafeCls_1995._SafeStr_4285)
         {
            return "report.status.info.appeal.action";
         }
         if(param3 == _SafeCls_1995._SafeStr_3994)
         {
            return "report.status.info.appeal.no_action";
         }
         return param2 ? (param1 ? "report.status.info.auto_moderated.action" : "report.status.info.auto_moderated.no_action") : (param1 ? "report.status.info.manually_moderated.action" : "report.status.info.manually_moderated.no_action");
      }
      
      private function relocateBubbleAndFocus() : void
      {
         var _loc1_:Rectangle = _SafeStr_7049.getGlobalRowRectangle(_shownObject);
         _SafeStr_6728.position = new Point(_loc1_.x + _loc1_.width - 2,_loc1_.y + _loc1_.height / 2 - _SafeStr_6728.height / 2);
         _SafeStr_6728.activate();
      }
      
      private function get reportsTableContainer() : _SafeCls_5986
      {
         return _window.findChildByName("reports_table_cont") as _SafeCls_5986;
      }
      
      private function get reportedDateText() : ITextWindow
      {
         return _SafeStr_6728.findChildByName("reported_date_txt") as ITextWindow;
      }
      
      private function get decisionDateText() : ITextWindow
      {
         return _SafeStr_6728.findChildByName("decision_date_txt") as ITextWindow;
      }
      
      private function get createdKeyText() : ITextWindow
      {
         return _SafeStr_6728.findChildByName("created_key_txt") as ITextWindow;
      }
      
      private function get actionText() : ITextWindow
      {
         return _SafeStr_6728.findChildByName("action_txt") as ITextWindow;
      }
      
      private function get actionDescText() : ITextWindow
      {
         return _SafeStr_6728.findChildByName("action_desc_txt") as ITextWindow;
      }
      
      private function get appealButton() : _SafeCls_5973
      {
         return _SafeStr_6728.findChildByName("appeal_button") as _SafeCls_5973;
      }
      
      private function get sanctionInfoText() : _SafeCls_6022
      {
         return _SafeStr_6728.findChildByName("sanction_info_txt") as _SafeCls_6022;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_684 = "_-zw"
 * @identifier _SafeCls_1091 = "_-gM"
 * @identifier _SafeCls_1423 = "_-a3"
 * @identifier _SafeCls_1995 = "_-fm"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6022 = "_-K2"
 * @identifier _SafeCls_6225 = "_-01E"
 * @identifier _SafePkg_253 = "_-92W"
 * @identifier _SafePkg_374 = "_-xz"
 * @identifier _SafePkg_1424 = "_-t1y"
 * @identifier _SafeStr_3931 = "_-1O"
 * @identifier _SafeStr_3994 = "_-F1r"
 * @identifier _SafeStr_4285 = "_-Sx"
 * @identifier _SafeStr_6728 = "_-O26"
 * @identifier _SafeStr_7049 = "_-q1P"
 * @identifier _SafeStr_8039 = "_-Zg"
 * @identifier _SafeStr_8460 = "_-S1f"
 */
