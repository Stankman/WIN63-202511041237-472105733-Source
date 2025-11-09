package com.sulake.habbo.window
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.IResourceManager;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime.IID;
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_1433;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.utils._SafeCls_403;
   import com.sulake.core.utils.profiler.ProfilerAgentTask;
   import com.sulake.core.window.IInputEventTracker;
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_4294;
   import com.sulake.core.window._SafeCls_6024;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window._SafeCls_4293;
   import com.sulake.core.window._SafeCls_4292;
   import com.sulake.core.window._SafeCls_6018;
   import com.sulake.core.window.components.HTMLTextController;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.*;
   import com.sulake.core.window.graphics.SkinContainer;
   import com.sulake.core.window.graphics.WindowRenderer;
   import com.sulake.core.window.graphics._SafeCls_5970;
   import com.sulake.core.window.graphics.renderer.ISkinRenderer;
   import com.sulake.core.window.theme.IThemeManager;
   import com.sulake.core.window.tools.*;
   import com.sulake.core.window.utils.DefaultAttStruct;
   import com.sulake.core.window.utils.INotify;
   import com.sulake.core.window.utils.MouseCursorControl;
   import com.sulake.core.window.utils._SafeCls_6061;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.core.window.utils._SafeCls_6019;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.freeflowchat._SafeCls_4303;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.window.handlers.HabbletLinkHandler;
   import com.sulake.habbo.window.theme.ThemeManager;
   import com.sulake.habbo.window.utils.AlertDialog;
   import com.sulake.habbo.window.utils.AlertDialogWithLink;
   import com.sulake.habbo.window.utils.ConfirmDialog;
   import com.sulake.habbo.window.utils.ElementPointerHandler;
   import com.sulake.habbo.window.utils.IModalDialog;
   import com.sulake.habbo.window.utils.ModalDialog;
   import com.sulake.habbo.window.utils.SimpleAlertDialog;
   import com.sulake.habbo.window.utils._SafeCls_6127;
   import com.sulake.habbo.window.utils.floorplaneditor.BCFloorPlanEditor;
   import com.sulake.habbo.window.utils.habbopedia.HabboPagesViewer;
   import com.sulake.habbo.window.widgets._SafeCls_6094;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboConfigurationManager;
   import com.sulake.iid.IIDHabboFreeFlowChat;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import flash.system.Capabilities;
   import flash.text.StyleSheet;
   import flash.utils.getTimer;
   
   public class HabboWindowManagerComponent extends _SafeCls_54 implements _SafeCls_4295, _SafeCls_4294, _SafeCls_4293, _SafeCls_75, IInputEventTracker, _SafeCls_4292
   {
      
      private static const NUMBER_OF_CONTEXT_LAYERS:uint = 4;
      
      private static const DEFAULT_CONTEXT_LAYER_INDEX:uint = 1;
      
      private static const TRACKING_EVENT_INPUT:Event = new Event("HABBO_WINDOW_TRACKING_EVENT_INPUT");
      
      private static const TRACKING_EVENT_RENDER:Event = new Event("HABBO_WINDOW_TRACKING_EVENT_RENDER");
      
      private static const TRACKING_EVENT_SLEEP:Event = new Event("HABBO_WINDOW_TRACKING_EVENT_SLEEP");
      
      private var _localization:_SafeCls_52;
      
      private var _windowContextArray:Array;
      
      private var _SafeStr_7391:_SafeCls_6018;
      
      private var _windowRenderer:_SafeCls_5970;
      
      private var _SafeStr_7229:SkinContainer;
      
      private var _SafeStr_8645:Boolean = false;
      
      private var _SafeStr_9279:ProfilerOutput;
      
      private var _profilerAgentTaskUpdate:ProfilerAgentTask;
      
      private var _profilerAgentTaskRedraw:ProfilerAgentTask;
      
      private var _SafeStr_9948:ThemeManager;
      
      private var _SafeStr_7944:ResourceManager;
      
      private var _hintManager:HintManager;
      
      private var _avatarRenderer:_SafeCls_4301;
      
      private var _communication:_SafeCls_59;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _freeFlowChat:_SafeCls_4303;
      
      private var _catalog:IHabboCatalog;
      
      private var _SafeStr_4000:Boolean = false;
      
      private var _roomEngine:IRoomEngine;
      
      private var _SafeStr_10729:uint;
      
      private var _bcfloorPlanEditor:BCFloorPlanEditor;
      
      private var _SafeStr_7952:HabboPagesViewer;
      
      private var _SafeStr_7931:HabbletLinkHandler;
      
      private var _SafeStr_8531:ElementPointerHandler;
      
      public function HabboWindowManagerComponent(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
         _SafeCls_403.refresh();
         HTMLTextController.defaultLinkTarget = "habboMain";
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _roomEngine;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         },false),new ComponentDependency(new IIDHabboFreeFlowChat(),function(param1:_SafeCls_4303):void
         {
            _freeFlowChat = param1;
         },false),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         },false),new ComponentDependency(new IIDHabboConfigurationManager(),function(param1:_SafeCls_53):void
         {
         },false,[{
            "type":"complete",
            "callback":onConfigurationComplete
         }]),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_4301):void
         {
            _avatarRenderer = param1;
         },false),new ComponentDependency(new IIDHabboCommunicationManager(),setCommunicationManager,false),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },false)]);
      }
      
      private function setCommunicationManager(param1:_SafeCls_59) : void
      {
         _communication = param1;
      }
      
      private function onConfigurationComplete(param1:Event) : void
      {
         if(_communication != null)
         {
            _bcfloorPlanEditor = new BCFloorPlanEditor(this);
            _SafeStr_8531 = new ElementPointerHandler(this);
         }
      }
      
      override protected function initComponent() : void
      {
         var _loc1_:int = getTimer();
         var _loc2_:IAsset = assets.getAssetByName("habbo_element_description_xml");
         _SafeStr_7229 = new SkinContainer();
         _SafeCls_6127.parse(_loc2_.content as XML,assets,_SafeStr_7229);
         _SafeStr_9948 = new ThemeManager(_SafeStr_7229);
         _SafeStr_7944 = new ResourceManager(this);
         _hintManager = new HintManager(this);
         _windowRenderer = new WindowRenderer(_SafeStr_7229);
         _windowContextArray = new Array(4);
         var _loc4_:Rectangle = new Rectangle(0,0,context.displayObjectContainer.stage.stageWidth,context.displayObjectContainer.stage.stageHeight);
         var _loc3_:uint = 0;
         while(true)
         {
            _windowContextArray[0] = new WindowContext("layer_" + 0,_windowRenderer,this,this,_SafeStr_7944,_localization,this,context.displayObjectContainer,_loc4_,context.linkEventTrackers);
            _loc3_ = 0 + 1;
         }
      }
      
      public function toggleFullScreen() : void
      {
         if(context.displayObjectContainer.stage.displayState == "fullScreenInteractive")
         {
            context.displayObjectContainer.stage.displayState = "normal";
         }
         else
         {
            context.displayObjectContainer.stage.displayState = "fullScreenInteractive";
         }
      }
      
      private function receiveProfilerInterface(param1:IID, param2:IUnknown) : void
      {
         var _loc3_:_SafeCls_1433 = param2 as _SafeCls_1433;
         if(_loc3_ != null)
         {
            if(!_SafeStr_9279)
            {
               _SafeStr_9279 = new ProfilerOutput(context,this,_windowRenderer);
            }
            _SafeStr_9279.profiler = _loc3_;
            _profilerAgentTaskUpdate = new ProfilerAgentTask("Update","Event processing");
            _loc3_.getProfilerAgentForReceiver(this).addSubTask(_profilerAgentTaskUpdate);
            _profilerAgentTaskRedraw = new ProfilerAgentTask("Redraw","Window rasterizer");
            _loc3_.getProfilerAgentForReceiver(this).addSubTask(_profilerAgentTaskRedraw);
            _SafeStr_8645 = true;
         }
      }
      
      private function receiveLoggerInterface(param1:IID, param2:IUnknown) : void
      {
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_7931 != null)
            {
               context.removeLinkEventTracker(_SafeStr_7931);
               _SafeStr_7931.dispose();
               _SafeStr_7931 = null;
            }
            if(_SafeStr_8531 != null)
            {
               _SafeStr_8531.dispose();
               _SafeStr_8531 = null;
            }
            removeUpdateReceiver(this);
            if(_bcfloorPlanEditor != null)
            {
               _bcfloorPlanEditor.dispose();
               _bcfloorPlanEditor = null;
            }
            if(_SafeStr_7952)
            {
               _SafeStr_7952.dispose();
               _SafeStr_7952 = null;
            }
            if(_windowContextArray)
            {
               while(_windowContextArray.length > 0)
               {
                  _SafeCls_47(_windowContextArray.pop()).dispose();
               }
            }
            _windowContextArray = null;
            if(_windowRenderer)
            {
               _windowRenderer.dispose();
               _windowRenderer = null;
            }
            if(_SafeStr_7229)
            {
               _SafeStr_7229.dispose();
               _SafeStr_7229 = null;
            }
            if(_SafeStr_7944 != null)
            {
               _SafeStr_7944.dispose();
               _SafeStr_7944 = null;
            }
            if(_hintManager != null)
            {
               _hintManager.dispose();
               _hintManager = null;
            }
            super.dispose();
         }
      }
      
      public function create(param1:String, param2:uint, param3:uint, param4:uint, param5:Rectangle, param6:Function = null, param7:String = "", param8:uint = 0, param9:Array = null, param10:_SafeCls_5959 = null, param11:Array = null, param12:String = "") : _SafeCls_5959
      {
         return _SafeStr_7391.create(param1,param7,param2,param3,param4,param5,param6,param10,param8,param11,param12,param9);
      }
      
      public function destroy(param1:_SafeCls_5959) : void
      {
         param1.destroy();
      }
      
      public function buildFromXML(param1:XML, param2:uint = 1, param3:_SafeCls_58 = null) : _SafeCls_5959
      {
         var _loc4_:_SafeCls_5959 = getWindowContext(param2).getWindowParser().parseAndConstruct(param1,null,param3);
         if(_loc4_ is _SafeCls_6138)
         {
            _SafeCls_6138(_loc4_).helpButtonAction = openHelpPage;
         }
         return _loc4_;
      }
      
      public function windowToXMLString(param1:_SafeCls_5959) : String
      {
         return _SafeStr_7391.getWindowParser().windowToXMLString(param1);
      }
      
      public function getLayoutByTypeAndStyle(param1:uint, param2:uint) : XML
      {
         return _SafeStr_7229.getWindowLayoutByTypeAndStyle(param1,param2);
      }
      
      public function getDefaultsByTypeAndStyle(param1:uint, param2:uint) : DefaultAttStruct
      {
         return _SafeStr_7229.getDefaultAttributesByTypeAndStyle(param1,param2);
      }
      
      public function getRendererByTypeAndStyle(param1:uint, param2:uint) : ISkinRenderer
      {
         return _SafeStr_7229.getSkinRendererByTypeAndStyle(param1,param2);
      }
      
      public function createWindow(param1:String, param2:String = "", param3:uint = 0, param4:uint = 0, param5:uint = 0, param6:Rectangle = null, param7:Function = null, param8:uint = 0, param9:uint = 1, param10:String = "") : _SafeCls_5959
      {
         return _windowContextArray[param9].create(param1,param2,param3,param4,param5,param6,param7,null,param8,null,null,null);
      }
      
      public function removeWindow(param1:String, param2:uint = 1) : void
      {
         var _loc3_:_SafeCls_6080 = null;
         _loc3_ = _windowContextArray[param2].getDesktopWindow();
         var _loc4_:_SafeCls_5959 = _loc3_.getChildByName(param1);
         if(_loc4_ != null)
         {
            _loc4_.destroy();
         }
      }
      
      public function getWindowByName(param1:String, param2:uint = 1) : _SafeCls_5959
      {
         return _windowContextArray[param2].getDesktopWindow().getChildByName(param1);
      }
      
      public function getActiveWindow(param1:uint = 1) : _SafeCls_5959
      {
         return _windowContextArray[param1].getDesktopWindow().getChildAt(_SafeStr_7391.getDesktopWindow().numChildren - 1);
      }
      
      public function getWindowContext(param1:uint) : _SafeCls_6018
      {
         return _windowContextArray[param1];
      }
      
      public function getDesktop(param1:uint) : _SafeCls_6080
      {
         var _loc2_:_SafeCls_6018 = _windowContextArray[param1];
         return _loc2_ ? _loc2_.getDesktopWindow() : null;
      }
      
      public function notify(param1:String, param2:String, param3:Function, param4:uint = 0) : INotify
      {
         var _loc6_:IAsset = assets.getAssetByName("habbo_window_alert_xml");
         if(!_loc6_)
         {
            throw new Error("Failed to initialize alert dialog; missing asset!");
         }
         var _loc5_:XML = _loc6_.content as XML;
         return new AlertDialog(this,_loc5_,param1,param2,param4,param3,false);
      }
      
      public function alert(param1:String, param2:String, param3:uint, param4:Function) : _SafeCls_5964
      {
         var _loc6_:IAsset = assets.getAssetByName("habbo_window_alert_xml");
         if(!_loc6_)
         {
            throw new Error("Failed to initialize alert dialog; missing asset!");
         }
         var _loc5_:XML = _loc6_.content as XML;
         return new AlertDialog(this,_loc5_,param1,param2,param3,param4,false);
      }
      
      public function alertWithModal(param1:String, param2:String, param3:uint, param4:Function) : _SafeCls_5964
      {
         var _loc6_:IAsset = assets.getAssetByName("habbo_window_alert_xml");
         if(!_loc6_)
         {
            throw new Error("Failed to initialize alert dialog; missing asset!");
         }
         var _loc5_:XML = _loc6_.content as XML;
         return new AlertDialog(this,_loc5_,param1,param2,param3,param4,true);
      }
      
      public function alertWithLink(param1:String, param2:String, param3:String, param4:String, param5:uint, param6:Function) : _SafeCls_6019
      {
         var _loc8_:IAsset = assets.getAssetByName("habbo_window_alert_link_xml");
         if(!_loc8_)
         {
            throw new Error("Failed to initialize alert dialog; missing asset!");
         }
         var _loc7_:XML = _loc8_.content as XML;
         return new AlertDialogWithLink(this,_loc7_,param1,param2,param3,param4,param5,param6);
      }
      
      public function confirm(param1:String, param2:String, param3:uint, param4:Function) : _SafeCls_6061
      {
         var _loc6_:IAsset = assets.getAssetByName("habbo_window_confirm_xml");
         if(!_loc6_)
         {
            throw new Error("Failed to initialize aleret dialog; missing asset!");
         }
         var _loc5_:XML = _loc6_.content as XML;
         return new ConfirmDialog(this,_loc5_,param1,param2,param3,param4,false);
      }
      
      public function confirmWithModal(param1:String, param2:String, param3:uint, param4:Function) : _SafeCls_6061
      {
         var _loc6_:IAsset = assets.getAssetByName("habbo_window_confirm_xml");
         if(!_loc6_)
         {
            throw new Error("Failed to initialize alert dialog; missing asset!");
         }
         var _loc5_:XML = _loc6_.content as XML;
         return new ConfirmDialog(this,_loc5_,param1,param2,param3,param4,true);
      }
      
      public function registerLocalizationParameter(param1:String, param2:String, param3:String, param4:String = "%") : void
      {
         _localization.registerParameter(param1,param2,param3,param4);
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:int = 0;
         if(_SafeStr_8645)
         {
            _profilerAgentTaskUpdate.start();
         }
         if(WindowContext.inputEventQueue.length > 0)
         {
            events.dispatchEvent(TRACKING_EVENT_INPUT);
            _loc2_ = 4 - 1;
            while(_loc2_ >= 0)
            {
               _windowContextArray[_loc2_].update(param1);
               _loc2_--;
            }
         }
         if(_SafeStr_8645)
         {
            _profilerAgentTaskUpdate.stop();
         }
         if(_SafeStr_8645)
         {
            _profilerAgentTaskRedraw.start();
         }
         events.dispatchEvent(TRACKING_EVENT_RENDER);
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _windowContextArray[_loc2_].render(param1);
            _loc2_++;
         }
         if(_SafeStr_8645)
         {
            _profilerAgentTaskRedraw.stop();
         }
         if(WindowContext.inputEventQueue.length > 0)
         {
            WindowContext.inputEventQueue.flush();
         }
         MouseCursorControl.change();
         events.dispatchEvent(TRACKING_EVENT_SLEEP);
      }
      
      override public function purge() : void
      {
         super.purge();
         if(_windowRenderer)
         {
            _windowRenderer.purge();
         }
      }
      
      public function addMouseEventTracker(param1:IInputEventTracker) : void
      {
         for each(var _loc2_ in _windowContextArray)
         {
            _loc2_.addMouseEventTracker(param1);
         }
      }
      
      public function removeMouseEventTracker(param1:IInputEventTracker) : void
      {
         for each(var _loc2_ in _windowContextArray)
         {
            _loc2_.removeMouseEventTracker(param1);
         }
      }
      
      public function eventReceived(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param2 != null)
         {
            if(param1.type == "WME_CLICK")
            {
               ErrorReportStorage.setParameter("click_time",new Date().getTime().toString());
               ErrorReportStorage.setParameter("click_target",param2.name + ": " + param2.toString());
            }
            else if(param1.type == "WME_UP")
            {
               ErrorReportStorage.setParameter("mouse_up_time",new Date().getTime().toString());
               ErrorReportStorage.setParameter("mouse_up_target",param2.name + ": " + param2.toString());
            }
         }
      }
      
      private function performTestCases() : void
      {
         _SafeCls_48.log("type: " + Capabilities.playerType + " debugger: " + Capabilities.isDebugger + " version: " + Capabilities.version);
      }
      
      public function findWindowByName(param1:String) : _SafeCls_5959
      {
         var _loc2_:_SafeCls_5959 = null;
         for each(var _loc3_ in _windowContextArray)
         {
            _loc2_ = _loc3_.findWindowByName(param1);
            if(_loc2_)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function findWindowByTag(param1:String) : _SafeCls_5959
      {
         var _loc2_:_SafeCls_5959 = null;
         for each(var _loc3_ in _windowContextArray)
         {
            _loc2_ = _loc3_.findWindowByTag(param1);
            if(_loc2_)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function groupWindowsWithTag(param1:String, param2:Array, param3:int = 0) : uint
      {
         var _loc4_:uint = 0;
         for each(var _loc5_ in _windowContextArray)
         {
            _loc4_ += _loc5_.groupChildrenWithTag(param1,param2,param3);
         }
         return _loc4_;
      }
      
      public function getThemeManager() : IThemeManager
      {
         return _SafeStr_9948;
      }
      
      public function createUnseenItemCounter() : _SafeCls_5986
      {
         var _loc1_:IAsset = assets.getAssetByName("unseen_item_counter_xml") as IAsset;
         var _loc2_:XML = _loc1_.content as XML;
         return buildFromXML(_loc2_) as _SafeCls_5986;
      }
      
      public function createWidget(param1:String, param2:_SafeCls_6062) : _SafeCls_6024
      {
         var _loc3_:Class = _SafeCls_6094._SafeStr_6639[param1];
         if(_loc3_ != null)
         {
            return new _loc3_(param2,this);
         }
         throw new Error("Unknown widget type " + param1 + "! You might need to update Glaze to be able to work on this layout.");
      }
      
      public function get avatarRenderer() : _SafeCls_4301
      {
         return _avatarRenderer;
      }
      
      public function get resourceManager() : IResourceManager
      {
         return _SafeStr_7944;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _localization;
      }
      
      public function buildModalDialogFromXML(param1:XML) : IModalDialog
      {
         return new ModalDialog(this,param1);
      }
      
      public function get communication() : _SafeCls_59
      {
         return _communication;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function simpleAlert(param1:String, param2:String, param3:String, param4:String = null, param5:String = null, param6:_SafeCls_58 = null, param7:String = null, param8:Function = null, param9:Function = null) : void
      {
         new SimpleAlertDialog(this,param1,param2,param3,param4,param5,param6,param7,param8,param9);
      }
      
      public function registerHintWindow(param1:String, param2:_SafeCls_5959, param3:int = 1) : void
      {
         _hintManager.registerWindow(param1,param2,param3);
      }
      
      public function unregisterHintWindow(param1:String) : void
      {
         _hintManager.unregisterWindow(param1);
      }
      
      public function showHint(param1:String, param2:Rectangle = null) : void
      {
         _hintManager.showHint(param1,param2);
      }
      
      public function hideHint() : void
      {
         _hintManager.hideHint();
      }
      
      public function hideMatchingHint(param1:String) : void
      {
         _hintManager.hideMatchingHint(param1);
      }
      
      public function displayFloorPlanEditor() : void
      {
         if(_bcfloorPlanEditor == null)
         {
            _bcfloorPlanEditor = new BCFloorPlanEditor(this);
         }
         if(_bcfloorPlanEditor != null)
         {
            _bcfloorPlanEditor.visible = true;
         }
      }
      
      public function openHelpPage(param1:String) : void
      {
         if(_SafeStr_7952 != null)
         {
            _SafeStr_7952.openPage(param1);
         }
      }
      
      public function get habboPagesStyleSheet() : StyleSheet
      {
         return HabboPagesViewer.styleSheet;
      }
      
      public function get freeFlowChat() : _SafeCls_4303
      {
         return _freeFlowChat;
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_403 = "_-zm"
 * @identifier _SafeCls_1433 = "_-OC"
 * @identifier _SafeCls_4292 = "_-er"
 * @identifier _SafeCls_4293 = "_-e1f"
 * @identifier _SafeCls_4294 = "_-21i"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4303 = "_-K2G"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5970 = "_-41D"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6018 = "_-kc"
 * @identifier _SafeCls_6019 = "_-J1s"
 * @identifier _SafeCls_6024 = "_-62O"
 * @identifier _SafeCls_6061 = "_-82X"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeCls_6094 = "_-Pg"
 * @identifier _SafeCls_6127 = "_-M2Y"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6639 = "_-YL"
 * @identifier _SafeStr_7229 = "_-27"
 * @identifier _SafeStr_7391 = "_-M2g"
 * @identifier _SafeStr_7931 = "_-B22"
 * @identifier _SafeStr_7944 = "_-pv"
 * @identifier _SafeStr_7952 = "_-k1I"
 * @identifier _SafeStr_8531 = "_-F1a"
 * @identifier _SafeStr_8645 = "_-t8"
 * @identifier _SafeStr_9279 = "_-H1s"
 * @identifier _SafeStr_9948 = "_-D20"
 * @identifier _SafeStr_10729 = "_-n1H"
 */
