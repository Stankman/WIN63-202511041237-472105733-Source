package com.sulake.habbo.navigator
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class AlertView implements _SafeCls_47
   {
      
      private static var _SafeStr_7910:Dictionary = new Dictionary();
      
      private var _navigator:_SafeCls_4297;
      
      protected var _SafeStr_6914:_SafeCls_6138;
      
      protected var _xmlFileName:String;
      
      protected var _SafeStr_2752:String;
      
      protected var _disposed:Boolean;
      
      public function AlertView(param1:_SafeCls_4297, param2:String, param3:String = null)
      {
         super();
         _navigator = param1;
         _xmlFileName = param2;
         _SafeStr_2752 = param3;
      }
      
      public static function findAlertView(param1:_SafeCls_5959) : AlertView
      {
         if(_SafeStr_7910 != null)
         {
            for each(var _loc2_ in _SafeStr_7910)
            {
               if(_loc2_._SafeStr_6914 == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function show() : void
      {
         var _loc2_:AlertView = _SafeStr_7910[_xmlFileName] as AlertView;
         if(_loc2_ != null)
         {
            _loc2_.dispose();
         }
         _SafeStr_6914 = getAlertWindow();
         if(_SafeStr_2752 != null)
         {
            _SafeStr_6914.caption = _SafeStr_2752;
         }
         setupAlertWindow(_SafeStr_6914);
         var _loc1_:Rectangle = Util.getLocationRelativeTo(_SafeStr_6914.desktop,_SafeStr_6914.width,_SafeStr_6914.height);
         _SafeStr_6914.x = _loc1_.x;
         _SafeStr_6914.y = _loc1_.y;
         _SafeStr_7910[_xmlFileName] = this;
         _SafeStr_6914.activate();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_7910[_xmlFileName] == this)
         {
            _SafeStr_7910[_xmlFileName] = null;
         }
         _disposed = true;
         if(_SafeStr_6914 != null)
         {
            _SafeStr_6914.destroy();
            _SafeStr_6914 = null;
         }
         _navigator = null;
      }
      
      internal function setupAlertWindow(param1:_SafeCls_6138) : void
      {
      }
      
      internal function onClose(param1:WindowMouseEvent) : void
      {
         dispose();
      }
      
      private function getAlertWindow() : _SafeCls_6138
      {
         var _loc2_:_SafeCls_6138 = _navigator.getXmlWindow(this._xmlFileName,2) as _SafeCls_6138;
         var _loc1_:_SafeCls_5959 = _loc2_.findChildByTag("close");
         if(_loc1_ != null)
         {
            _loc1_.addEventListener("WME_CLICK",onClose);
         }
         return _loc2_;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get navigator() : _SafeCls_4297
      {
         return _navigator;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_4297 = "_-AX"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_2752 = "_-H1b"
 * @identifier _SafeStr_6914 = "_-8b"
 * @identifier _SafeStr_7910 = "_-L2f"
 */
