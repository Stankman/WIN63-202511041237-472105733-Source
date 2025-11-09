package com.sulake.core.window.services
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_6018;
   import flash.display.DisplayObject;
   
   public class ServiceManager implements IInternalWindowServices, _SafeCls_47
   {
      
      private var _SafeStr_10144:uint;
      
      private var _SafeStr_2622:DisplayObject;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_7391:_SafeCls_6018;
      
      private var _SafeStr_8248:IMouseDraggingService;
      
      private var _SafeStr_8158:IMouseScalingService;
      
      private var _SafeStr_8311:IMouseListenerService;
      
      private var _SafeStr_8309:_SafeCls_6327;
      
      private var _SafeStr_8339:IToolTipAgentService;
      
      private var _SafeStr_8211:_SafeCls_6374;
      
      public function ServiceManager(param1:_SafeCls_6018, param2:DisplayObject)
      {
         super();
         _SafeStr_10144 = 0;
         _SafeStr_2622 = param2;
         _SafeStr_7391 = param1;
         _SafeStr_8248 = new WindowMouseDragger(param2);
         _SafeStr_8158 = new WindowMouseScaler(param2);
         _SafeStr_8311 = new WindowMouseListener(param2);
         _SafeStr_8309 = new FocusManager(param2);
         _SafeStr_8339 = new WindowToolTipAgent(param2);
         _SafeStr_8211 = new GestureAgentService();
      }
      
      public function dispose() : void
      {
         if(_SafeStr_8248 != null)
         {
            _SafeStr_8248.dispose();
            _SafeStr_8248 = null;
         }
         if(_SafeStr_8158 != null)
         {
            _SafeStr_8158.dispose();
            _SafeStr_8158 = null;
         }
         if(_SafeStr_8311 != null)
         {
            _SafeStr_8311.dispose();
            _SafeStr_8311 = null;
         }
         if(_SafeStr_8309 != null)
         {
            _SafeStr_8309.dispose();
            _SafeStr_8309 = null;
         }
         if(_SafeStr_8339 != null)
         {
            _SafeStr_8339.dispose();
            _SafeStr_8339 = null;
         }
         if(_SafeStr_8211 != null)
         {
            _SafeStr_8211.dispose();
            _SafeStr_8211 = null;
         }
         _SafeStr_2622 = null;
         _SafeStr_7391 = null;
         _disposed = true;
      }
      
      public function getMouseDraggingService() : IMouseDraggingService
      {
         return _SafeStr_8248;
      }
      
      public function getMouseScalingService() : IMouseScalingService
      {
         return _SafeStr_8158;
      }
      
      public function getMouseListenerService() : IMouseListenerService
      {
         return _SafeStr_8311;
      }
      
      public function getFocusManagerService() : _SafeCls_6327
      {
         return _SafeStr_8309;
      }
      
      public function getToolTipAgentService() : IToolTipAgentService
      {
         return _SafeStr_8339;
      }
      
      public function getGestureAgentService() : _SafeCls_6374
      {
         return _SafeStr_8211;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_6018 = "_-kc"
 * @identifier _SafeCls_6327 = "_-01v"
 * @identifier _SafeCls_6374 = "_-i1u"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_7391 = "_-M2g"
 * @identifier _SafeStr_8158 = "_-F1C"
 * @identifier _SafeStr_8211 = "_-f6"
 * @identifier _SafeStr_8248 = "_-n1k"
 * @identifier _SafeStr_8309 = "_-k1B"
 * @identifier _SafeStr_8311 = "_-02p"
 * @identifier _SafeStr_8339 = "_-C1i"
 * @identifier _SafeStr_10144 = "_-hq"
 */
