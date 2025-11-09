package com.sulake.habbo.roomevents.wired_menu.tabs.tab_monitor
{
   import _SafePkg_224._SafeCls_223;
   import _SafePkg_1232._SafeCls_1231;
   import _SafePkg_218.WiredRoomStatsData;
   import _SafePkg_218._SafeCls_1104;
   import _SafePkg_218._SafeCls_2032;
   import _SafePkg_218._SafeCls_1317;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6022;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_592;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_969;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_404;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   import com.sulake.habbo.roomevents.wired_menu.roomlogs.WiredRoomLogsConfig;
   import com.sulake.habbo.roomevents.wired_menu.tabs.WiredMenuDefaultTab;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableColumn;
   import com.sulake.habbo.window.utils.tableview.TableView;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   
   public class WiredMenuMonitorTab extends WiredMenuDefaultTab implements _SafeCls_75
   {
      
      private static var POLL_MONITOR_MS:uint = 500;
      
      private static var CLEAR_LOGS_TIMEOUT:uint = 4000;
      
      private static var COLOR_RED:String = "ff5733";
      
      private static var COLOR_ORANGE:String = "BD7800";
      
      private static var COLOR_GREEN:String = "008000";
      
      private static var THRESHOLD_USAGE_1:Number = 0.3;
      
      private static var THRESHOLD_USAGE_2:Number = 0.7;
      
      private static var THRESHOLD_FURNI_1:Number = 0.6;
      
      private static var THRESHOLD_FURNI_2:Number = 0.85;
      
      private static var THRESHOLD_VARS_1:Number = 0.5;
      
      private static var THRESHOLD_VARS_2:Number = 0.8;
      
      public static var LOG_COLUMN_TYPE:String = "type";
      
      public static var _SafeStr_10099:String = "category";
      
      public static var _SafeStr_9628:String = "quantity";
      
      public static var LOG_COLUMN_LATEST:String = "latest";
      
      private var _SafeStr_8813:TableView;
      
      private var _SafeStr_9932:int = 0;
      
      private var _SafeStr_7626:WiredErrorInfoView = null;
      
      private var _SafeStr_9489:Number = 0;
      
      private var _SafeStr_2632:Vector.<_SafeCls_2032> = null;
      
      private var _SafeStr_2545:WiredRoomStatsData = null;
      
      public function WiredMenuMonitorTab(param1:WiredMenuController, param2:_SafeCls_5986)
      {
         super(param1,param2);
         createLogTable();
         addMessageEvent(new _SafeCls_1317(onRoomStatsEvent));
         addMessageEvent(new _SafeCls_1104(onErrorLogsEvent));
         clearButton.addEventListener("WME_CLICK",onClearButtonClicked);
         logOverviewButton.addEventListener("WME_CLICK",onLogOverviewButtonClicked);
         monitorImage2.addEventListener("WME_CLICK",onClickMonitor);
      }
      
      private static function colorize(param1:int, param2:int, param3:int, param4:Number, param5:Number) : String
      {
         var _loc6_:Number = (param1 - param2) / (param3 - param2);
         if(_loc6_ < param4)
         {
            return COLOR_GREEN;
         }
         if(_loc6_ < param5)
         {
            return COLOR_ORANGE;
         }
         return COLOR_RED;
      }
      
      private function createLogTable() : void
      {
         _SafeStr_8813 = new TableView(controller.windowManager,logTableContainer);
         var _loc1_:Array = [new TableColumn(LOG_COLUMN_TYPE,loc("wiredmenu.monitor.column.type"),0.33),new TableColumn(_SafeStr_10099,loc("wiredmenu.monitor.column.category"),0.22),new TableColumn(_SafeStr_9628,loc("wiredmenu.monitor.column.occurrences"),0.15),new TableColumn(LOG_COLUMN_LATEST,loc("wiredmenu.monitor.column.latest"),0.3)];
         _SafeStr_8813.initialize(Vector.<TableColumn>(_loc1_));
      }
      
      override public function startViewing() : void
      {
         super.startViewing();
         clearData();
         updateLoadingState();
         requestData();
      }
      
      override protected function isDataReady() : Boolean
      {
         return _SafeStr_2632 != null && _SafeStr_2545 != null;
      }
      
      private function clearData() : void
      {
         _SafeStr_2632 = null;
         _SafeStr_2545 = null;
      }
      
      private function requestData() : void
      {
         _SafeStr_9932 = getTimer();
         controller.send(new _SafeCls_969());
         controller.send(new _SafeCls_404());
      }
      
      private function onRoomStatsEvent(param1:_SafeCls_1317) : void
      {
         _SafeStr_2545 = param1.getParser().roomStats;
         if(isLoading)
         {
            updateLoadingState();
         }
         else
         {
            updateRoomStatsUI();
            updateImageUI();
         }
      }
      
      private function onErrorLogsEvent(param1:_SafeCls_1104) : void
      {
         _SafeStr_2632 = param1.getParser().errors;
         if(isLoading)
         {
            updateLoadingState();
         }
         else
         {
            updateErrorLogsUI();
            updateButtonsUI();
            updateImageUI();
         }
      }
      
      private function onClearButtonClicked(param1:WindowMouseEvent) : void
      {
         clearButton.disable();
         controller.send(new _SafeCls_592());
         _SafeStr_9489 = getTimer();
         setTimeout(updateButtonsUI,CLEAR_LOGS_TIMEOUT + 500);
      }
      
      private function onLogOverviewButtonClicked(param1:WindowMouseEvent) : void
      {
         controller.roomLogListController.send(new _SafeCls_1231(1,WiredRoomLogsConfig.PAGE_SIZE,-1,-1,""));
      }
      
      override protected function initializeInterface() : void
      {
         updateRoomStatsUI();
         updateErrorLogsUI();
         updateButtonsUI();
         updateImageUI();
      }
      
      private function updateRoomStatsUI() : void
      {
         statWiredUsageHtml.caption = localization.getLocalizationWithParams("wiredmenu.monitor.statistics.usage","","color",usageStatColor,"amount",_SafeStr_2545.executionCost.toFixed(0),"limit",_SafeStr_2545.executionCostCap.toFixed(0));
         statHeavyHtml.caption = localization.getLocalizationWithParams("wiredmenu.monitor.statistics.is_heavy","","color",_SafeStr_2545.isHeavy ? COLOR_ORANGE : COLOR_GREEN,"bool",_SafeStr_2545.isHeavy ? localization.getLocalization("wiredmenu.bool.yes") : localization.getLocalization("wiredmenu.bool.no"));
         statFloorCountHtml.caption = localization.getLocalizationWithParams("wiredmenu.monitor.statistics.floorfurni","","color",floorItemStatColor,"amount",_SafeStr_2545.floorItemCount,"limit",_SafeStr_2545.floorItemCap);
         statWallCountHtml.caption = localization.getLocalizationWithParams("wiredmenu.monitor.statistics.wallfurni","","color",wallItemStatColor,"amount",_SafeStr_2545.wallItemCount,"limit",_SafeStr_2545.wallItemCap);
         statPermFurniVarsHtml.caption = localization.getLocalizationWithParams("wiredmenu.monitor.statistics.perm_furni_vars","","color",varLimitColor(_SafeStr_2545.permanentFurniVariables,_SafeStr_2545.maxPermanentFurniVariables),"amount",_SafeStr_2545.permanentFurniVariables,"limit",_SafeStr_2545.maxPermanentFurniVariables);
         statPermUserVarsHtml.caption = localization.getLocalizationWithParams("wiredmenu.monitor.statistics.perm_user_vars","","color",varLimitColor(_SafeStr_2545.permanentUserVariables,_SafeStr_2545.maxPermanentUserVariables),"amount",_SafeStr_2545.permanentUserVariables,"limit",_SafeStr_2545.maxPermanentUserVariables);
         statPermGlobalVarsHtml.caption = localization.getLocalizationWithParams("wiredmenu.monitor.statistics.perm_global_vars","","color",varLimitColor(_SafeStr_2545.permanentGlobalVariables,_SafeStr_2545.maxPermanentGlobalVariables),"amount",_SafeStr_2545.permanentGlobalVariables,"limit",_SafeStr_2545.maxPermanentGlobalVariables);
      }
      
      private function get usageStatColor() : String
      {
         return colorize(_SafeStr_2545.executionCost,0,_SafeStr_2545.executionCostCap,THRESHOLD_USAGE_1,THRESHOLD_USAGE_2);
      }
      
      private function get floorItemStatColor() : String
      {
         return colorize(_SafeStr_2545.floorItemCount,0,_SafeStr_2545.floorItemCap,THRESHOLD_FURNI_1,THRESHOLD_FURNI_2);
      }
      
      private function get wallItemStatColor() : String
      {
         return colorize(_SafeStr_2545.wallItemCount,0,_SafeStr_2545.wallItemCap,THRESHOLD_FURNI_1,THRESHOLD_FURNI_2);
      }
      
      private function varLimitColor(param1:int, param2:int) : String
      {
         return colorize(param1,0,param2,THRESHOLD_VARS_1,THRESHOLD_VARS_2);
      }
      
      private function updateErrorLogsUI() : void
      {
         var _loc1_:Vector.<ITableObject> = new Vector.<ITableObject>();
         for each(var _loc2_ in _SafeStr_2632)
         {
            _loc1_.push(new ErrorDataTableObject(this,_loc2_,localization));
         }
         _SafeStr_8813.setObjects(_loc1_);
      }
      
      private function updateImageUI() : void
      {
         var _loc1_:Boolean = isFrankPanicking;
         monitorImage1.visible = !_loc1_;
         monitorImage2.visible = _loc1_;
      }
      
      private function get isFrankPanicking() : Boolean
      {
         if(_SafeStr_2545.isHeavy)
         {
            return true;
         }
         if(usageStatColor != COLOR_GREEN || floorItemStatColor != COLOR_GREEN || wallItemStatColor != COLOR_GREEN)
         {
            return true;
         }
         return hasErrors;
      }
      
      internal function onErrorLinkClicked(param1:_SafeCls_2032) : void
      {
         if(_SafeStr_7626 == null)
         {
            _SafeStr_7626 = new WiredErrorInfoView(controller);
         }
         _SafeStr_7626.initialize(param1);
         _SafeStr_7626.show();
      }
      
      private function updateButtonsUI() : void
      {
         Util.disableSection(logOverviewButton,!controller.hasReadPermission);
         var _loc1_:* = getTimer() < _SafeStr_9489 + CLEAR_LOGS_TIMEOUT;
         Util.disableSection(clearButton,!controller.hasWritePermission || _loc1_);
      }
      
      private function get hasErrors() : Boolean
      {
         for each(var _loc1_ in _SafeStr_2632)
         {
            if(_loc1_.throwCount > 0)
            {
               return true;
            }
         }
         return false;
      }
      
      override public function permissionsUpdated() : void
      {
         updateButtonsUI();
      }
      
      private function onClickMonitor(param1:WindowMouseEvent) : void
      {
         if(param1.localX < 14 || param1.localX > 61 || param1.localY < 45 || param1.localY > 107)
         {
            return;
         }
         controller.send(new _SafeCls_223("wf15",(param1.window as IStaticBitmapWrapperWindow).assetUri));
      }
      
      public function update(param1:uint) : void
      {
         if(!isViewing)
         {
            return;
         }
         var _loc2_:int = getTimer();
         if(_SafeStr_9932 < _loc2_ - POLL_MONITOR_MS)
         {
            requestData();
         }
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_7626 != null)
         {
            _SafeStr_7626.dispose();
            _SafeStr_7626 = null;
         }
         _SafeStr_8813.dispose();
         _SafeStr_2632 = null;
         _SafeStr_2545 = null;
         super.dispose();
      }
      
      private function get statWiredUsageHtml() : _SafeCls_6022
      {
         return container.findChildByName("statistics_usage_html") as _SafeCls_6022;
      }
      
      private function get statHeavyHtml() : _SafeCls_6022
      {
         return container.findChildByName("statistics_heavy_html") as _SafeCls_6022;
      }
      
      private function get statFloorCountHtml() : _SafeCls_6022
      {
         return container.findChildByName("statistics_floorfurni_html") as _SafeCls_6022;
      }
      
      private function get statWallCountHtml() : _SafeCls_6022
      {
         return container.findChildByName("statistics_wallfurni_html") as _SafeCls_6022;
      }
      
      private function get statPermFurniVarsHtml() : _SafeCls_6022
      {
         return container.findChildByName("statistics_perm_vars_furni_html") as _SafeCls_6022;
      }
      
      private function get statPermUserVarsHtml() : _SafeCls_6022
      {
         return container.findChildByName("statistics_perm_vars_user_html") as _SafeCls_6022;
      }
      
      private function get statPermGlobalVarsHtml() : _SafeCls_6022
      {
         return container.findChildByName("statistics_perm_vars_global_html") as _SafeCls_6022;
      }
      
      private function get logTableContainer() : _SafeCls_5986
      {
         return container.findChildByName("log_table_container") as _SafeCls_5986;
      }
      
      private function get clearButton() : _SafeCls_5973
      {
         return container.findChildByName("clear_log_btn") as _SafeCls_5973;
      }
      
      private function get logOverviewButton() : _SafeCls_5973
      {
         return container.findChildByName("log_overview_btn") as _SafeCls_5973;
      }
      
      private function get monitorImage1() : IStaticBitmapWrapperWindow
      {
         return container.findChildByName("monitor_image_1") as IStaticBitmapWrapperWindow;
      }
      
      private function get monitorImage2() : IStaticBitmapWrapperWindow
      {
         return container.findChildByName("monitor_image_2") as IStaticBitmapWrapperWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_223 = "_-FB"
 * @identifier _SafeCls_404 = "_-rs"
 * @identifier _SafeCls_592 = "_-MV"
 * @identifier _SafeCls_969 = "_-fq"
 * @identifier _SafeCls_1104 = "_-NI"
 * @identifier _SafeCls_1231 = "_-E1r"
 * @identifier _SafeCls_1317 = "_-g1u"
 * @identifier _SafeCls_2032 = "_-X1e"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6022 = "_-K2"
 * @identifier _SafePkg_218 = "_-Yj"
 * @identifier _SafePkg_224 = "_-G2E"
 * @identifier _SafePkg_1232 = "_-Ku"
 * @identifier _SafeStr_2545 = "_-O2O"
 * @identifier _SafeStr_2632 = "_-w12"
 * @identifier _SafeStr_7626 = "_-Qm"
 * @identifier _SafeStr_8813 = "_-91t"
 * @identifier _SafeStr_9489 = "_-d1c"
 * @identifier _SafeStr_9628 = "_-21q"
 * @identifier _SafeStr_9932 = "_-Cp"
 * @identifier _SafeStr_10099 = "_-o17"
 */
