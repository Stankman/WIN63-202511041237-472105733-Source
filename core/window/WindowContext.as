package com.sulake.core.window
{
   import com.sulake.core.assets.IResourceManager;
   import com.sulake.core.localization.ILocalizable;
   import com.sulake.core.localization._SafeCls_51;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.window.components.DesktopController;
   import com.sulake.core.window.components.SubstituteParentController;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.graphics.IGraphicContextHost;
   import com.sulake.core.window.graphics._SafeCls_5970;
   import com.sulake.core.window.services.IInternalWindowServices;
   import com.sulake.core.window.services.ServiceManager;
   import com.sulake.core.window.utils.EventProcessorState;
   import com.sulake.core.window.utils.IEventProcessor;
   import com.sulake.core.window.utils.IEventQueue;
   import com.sulake.core.window.utils.MouseEventProcessor;
   import com.sulake.core.window.utils.MouseEventQueue;
   import com.sulake.core.window.utils.WindowParser;
   import com.sulake.core.window.utils._SafeCls_6209;
   import com.sulake.core.window.utils.tablet.TabletEventProcessor;
   import com.sulake.core.window.utils.tablet.TabletEventQueue;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.geom.Rectangle;
   
   public class WindowContext implements _SafeCls_6018, _SafeCls_47, _SafeCls_75
   {
      
      public static const INPUT_MODE_MOUSE:uint = 0;
      
      public static const INPUT_MODE_TOUCH:uint = 1;
      
      public static const ERROR_UNKNOWN:int = 0;
      
      public static const ERROR_INVALID_WINDOW:int = 1;
      
      public static const ERROR_WINDOW_NOT_FOUND:int = 2;
      
      public static const ERROR_WINDOW_ALREADY_EXISTS:int = 3;
      
      public static const ERROR_UNKNOWN_WINDOW_TYPE:int = 4;
      
      public static const ERROR_DURING_EVENT_HANDLING:int = 5;
      
      public static var inputEventQueue:IEventQueue;
      
      private static var inputEventProcessor:IEventProcessor;
      
      private static var inputModeFlag:uint = 0;
      
      private static var _SafeStr_6770:_SafeCls_5970;
      
      private static var stage:Stage;
      
      public var inputEventTrackers:Vector.<IInputEventTracker>;
      
      private var _linkEventTrackers:Vector.<ILinkEventTracker>;
      
      private var _SafeStr_9533:EventProcessorState;
      
      protected var _localization:_SafeCls_51;
      
      protected var _rootDisplayObject:DisplayObjectContainer;
      
      protected var _throwErrors:Boolean = true;
      
      protected var _lastError:Error;
      
      protected var _SafeStr_8973:int = -1;
      
      protected var _SafeStr_8112:IInternalWindowServices;
      
      protected var _SafeStr_8588:_SafeCls_6209;
      
      protected var _SafeStr_8807:_SafeCls_4293;
      
      protected var _SafeStr_8946:_SafeCls_4292;
      
      protected var _SafeStr_7944:IResourceManager;
      
      protected var _SafeStr_6667:_SafeCls_6080;
      
      protected var _SafeStr_8448:SubstituteParentController;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_6839:Boolean = false;
      
      private var _rendering:Boolean = false;
      
      private var _name:String;
      
      private var _SafeStr_2343:_SafeCls_53;
      
      public function WindowContext(param1:String, param2:_SafeCls_5970, param3:_SafeCls_4293, param4:_SafeCls_4292, param5:IResourceManager, param6:_SafeCls_51, param7:_SafeCls_53, param8:DisplayObjectContainer, param9:Rectangle, param10:Vector.<ILinkEventTracker>)
      {
         super();
         _name = param1;
         _SafeStr_6770 = param2;
         _localization = param6;
         _SafeStr_2343 = param7;
         _rootDisplayObject = param8;
         _SafeStr_8112 = new ServiceManager(this,param8);
         _SafeStr_8807 = param3;
         _SafeStr_8946 = param4;
         _SafeStr_7944 = param5;
         _SafeStr_8588 = new WindowParser(this);
         inputEventTrackers = new Vector.<IInputEventTracker>(0);
         _linkEventTrackers = param10;
         if(!stage)
         {
            if(_rootDisplayObject is Stage)
            {
               stage = _rootDisplayObject as Stage;
            }
            else if(_rootDisplayObject.stage)
            {
               stage = _rootDisplayObject.stage;
            }
         }
         Classes.init();
         if(param9 == null)
         {
            param9 = new Rectangle(0,0,800,600);
         }
         _SafeStr_6667 = new DesktopController("_CONTEXT_DESKTOP_" + _name,this,param9);
         _SafeStr_6667.limits.maxWidth = param9.width;
         _SafeStr_6667.limits.maxHeight = param9.height;
         _rootDisplayObject.addChild(_SafeStr_6667.getDisplayObject());
         _rootDisplayObject.doubleClickEnabled = true;
         _rootDisplayObject.addEventListener("resize",stageResizedHandler);
         _SafeStr_9533 = new EventProcessorState(_SafeStr_6770,_SafeStr_6667,_SafeStr_6667,null,null,null,inputEventTrackers);
         inputMode = 0;
         _SafeStr_8448 = new SubstituteParentController(this);
      }
      
      public static function get inputMode() : uint
      {
         return inputModeFlag;
      }
      
      public static function set inputMode(param1:uint) : void
      {
         if(inputEventQueue)
         {
            if(inputEventQueue is _SafeCls_47)
            {
               _SafeCls_47(inputEventQueue).dispose();
            }
         }
         if(inputEventProcessor)
         {
            if(inputEventProcessor is _SafeCls_47)
            {
               _SafeCls_47(inputEventProcessor).dispose();
            }
         }
         switch(param1)
         {
            case INPUT_MODE_MOUSE:
               inputEventQueue = new MouseEventQueue(stage);
               inputEventProcessor = new MouseEventProcessor();
               try
               {
                  break;
               }
               catch(e:Error)
               {
                  break;
               }
               break;
            case 1:
               inputEventQueue = new TabletEventQueue(stage);
               inputEventProcessor = new TabletEventProcessor();
               try
               {
                  break;
               }
               catch(e:Error)
               {
                  break;
               }
               break;
            default:
               inputMode = INPUT_MODE_MOUSE;
               throw new Error("Unknown input mode " + param1);
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _disposed = true;
            _rootDisplayObject.removeEventListener("resize",stageResizedHandler);
            _rootDisplayObject.removeChild(IGraphicContextHost(_SafeStr_6667).getGraphicContext(true) as DisplayObject);
            _SafeStr_6667.destroy();
            _SafeStr_6667 = null;
            _SafeStr_8448.destroy();
            _SafeStr_8448 = null;
            if(_SafeStr_8112 is _SafeCls_47)
            {
               _SafeCls_47(_SafeStr_8112).dispose();
            }
            _SafeStr_8112 = null;
            _SafeStr_8588.dispose();
            _SafeStr_8588 = null;
            _SafeStr_6770 = null;
            _localization = null;
            _rootDisplayObject = null;
            _SafeStr_8807 = null;
            _SafeStr_8946 = null;
            _SafeStr_7944 = null;
         }
      }
      
      public function getLastError() : Error
      {
         return _lastError;
      }
      
      public function getLastErrorCode() : int
      {
         return _SafeStr_8973;
      }
      
      public function handleError(param1:int, param2:Error) : void
      {
         _lastError = param2;
         _SafeStr_8973 = param1;
         if(_throwErrors)
         {
            throw param2;
         }
      }
      
      public function flushError() : void
      {
         _lastError = null;
         _SafeStr_8973 = -1;
      }
      
      public function getWindowServices() : IInternalWindowServices
      {
         return _SafeStr_8112;
      }
      
      public function getWindowParser() : _SafeCls_6209
      {
         return _SafeStr_8588;
      }
      
      public function getWindowFactory() : _SafeCls_4293
      {
         return _SafeStr_8807;
      }
      
      public function getDesktopWindow() : _SafeCls_6080
      {
         return _SafeStr_6667;
      }
      
      public function findWindowByName(param1:String) : _SafeCls_5959
      {
         return _SafeStr_6667.findChildByName(param1);
      }
      
      public function findWindowByTag(param1:String) : _SafeCls_5959
      {
         return _SafeStr_6667.findChildByTag(param1);
      }
      
      public function groupChildrenWithTag(param1:String, param2:Array, param3:int = 0) : uint
      {
         return _SafeStr_6667.groupChildrenWithTag(param1,param2,param3);
      }
      
      public function registerLocalizationListener(param1:String, param2:_SafeCls_5959) : void
      {
         _localization.registerListener(param1,param2 as ILocalizable);
      }
      
      public function removeLocalizationListener(param1:String, param2:_SafeCls_5959) : void
      {
         _localization.removeListener(param1,param2 as ILocalizable);
      }
      
      public function create(param1:String, param2:String, param3:uint, param4:uint, param5:uint, param6:Rectangle, param7:Function, param8:_SafeCls_5959, param9:uint, param10:Array = null, param11:String = "", param12:Array = null) : _SafeCls_5959
      {
         var _loc14_:_SafeCls_5959 = null;
         var _loc13_:Class = Classes.getWindowClassByType(param3);
         if(_loc13_ == null)
         {
            handleError(4,new Error("Failed to solve implementation for window \"" + param1 + "\"!"));
            return null;
         }
         if(param8 == null)
         {
            if(param5 & 0x10)
            {
               param8 = _SafeStr_8448;
            }
         }
         _loc14_ = new _loc13_(param1,param3,param4,param5,this,param6,param8 ?? _SafeStr_6667,param7,param10,param12,param9);
         _loc14_.dynamicStyle = param11;
         if(param2 && param2.length)
         {
            _loc14_.caption = param2;
         }
         return _loc14_;
      }
      
      public function destroy(param1:_SafeCls_5959) : Boolean
      {
         if(param1 == _SafeStr_6667)
         {
            _SafeStr_6667 = null;
         }
         if(param1.state != 1073741824)
         {
            param1.destroy();
         }
         return true;
      }
      
      public function invalidate(param1:_SafeCls_5959, param2:Rectangle, param3:uint) : void
      {
         if(!disposed)
         {
            _SafeStr_6770.addToRenderQueue(param1,param2,param3);
         }
      }
      
      public function update(param1:uint) : void
      {
         _SafeStr_6839 = true;
         if(_lastError)
         {
            var _loc2_:Error = _lastError;
            _lastError = null;
            throw null;
         }
         inputEventProcessor.process(_SafeStr_9533,inputEventQueue);
         _SafeStr_6839 = false;
      }
      
      public function render(param1:uint) : void
      {
         _rendering = true;
         _SafeStr_6770.render();
         _rendering = false;
      }
      
      private function stageResizedHandler(param1:Event) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(_SafeStr_6667 != null && !_SafeStr_6667.disposed)
         {
            if(_rootDisplayObject is Stage)
            {
               _loc2_ = int(Stage(_rootDisplayObject).stageWidth);
               _loc3_ = int(Stage(_rootDisplayObject).stageHeight);
            }
            else
            {
               _loc2_ = _rootDisplayObject.width;
               _loc3_ = _rootDisplayObject.height;
            }
            if(_loc2_ >= 10 && _loc3_ >= 10)
            {
               _SafeStr_6667.limits.maxWidth = _loc2_;
               _SafeStr_6667.limits.maxHeight = _loc3_;
               _SafeStr_6667.width = _loc2_;
               _SafeStr_6667.height = _loc3_;
            }
         }
      }
      
      public function addMouseEventTracker(param1:IInputEventTracker) : void
      {
         if(inputEventTrackers.indexOf(param1) < 0)
         {
            inputEventTrackers.push(param1);
         }
      }
      
      public function removeMouseEventTracker(param1:IInputEventTracker) : void
      {
         var _loc2_:int = int(inputEventTrackers.indexOf(param1));
         if(_loc2_ > -1)
         {
            inputEventTrackers.splice(_loc2_,1);
         }
      }
      
      public function getResourceManager() : IResourceManager
      {
         return _SafeStr_7944;
      }
      
      public function getWidgetFactory() : _SafeCls_4292
      {
         return _SafeStr_8946;
      }
      
      public function get linkEventTrackers() : Vector.<ILinkEventTracker>
      {
         return _linkEventTrackers;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_51 = "_-12t"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_4292 = "_-er"
 * @identifier _SafeCls_4293 = "_-e1f"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5970 = "_-41D"
 * @identifier _SafeCls_6018 = "_-kc"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeCls_6209 = "_-h1N"
 * @identifier _SafeStr_2343 = "_-Z18"
 * @identifier _SafeStr_6667 = "_-K2a"
 * @identifier _SafeStr_6770 = "_-z1U"
 * @identifier _SafeStr_6839 = "_-M23"
 * @identifier _SafeStr_7944 = "_-pv"
 * @identifier _SafeStr_8112 = "_-e1S"
 * @identifier _SafeStr_8448 = "_-a1o"
 * @identifier _SafeStr_8588 = "_-l19"
 * @identifier _SafeStr_8807 = "_-nr"
 * @identifier _SafeStr_8946 = "_-g1i"
 * @identifier _SafeStr_8973 = "_-I1d"
 * @identifier _SafeStr_9533 = "_-I1K"
 */
