package com.sulake.habbo.ui.widget.chatinput.styleselector
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.habbo.session.ISessionDataManager;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class ChatStyleGridView implements _SafeCls_47
   {
      
      private static const SCREEN_LEFT_BORDER:int = 92;
      
      private var _window:_SafeCls_6057;
      
      private var _SafeStr_9106:ChatStyleSelector;
      
      public function ChatStyleGridView(param1:ChatStyleSelector, param2:ISessionDataManager)
      {
         super();
         _SafeStr_9106 = param1;
         var _loc3_:_SafeCls_55 = param1.chatInputView.widget.assets;
         _window = _SafeCls_6057(param1.chatInputView.widget.windowManager.buildFromXML(XML(_loc3_.getAssetByName("styleselector_menu_new_xml").content)));
         _window.visible = false;
      }
      
      public function dispose() : void
      {
         _window.dispose();
         _window = null;
         _SafeStr_9106 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _window == null;
      }
      
      public function get grid() : IItemGridWindow
      {
         return IItemGridWindow(_window.findChildByName("itemgrid"));
      }
      
      public function get window() : _SafeCls_6057
      {
         return _window;
      }
      
      public function alignToSelector(param1:_SafeCls_5986) : void
      {
         var _loc4_:Rectangle = new Rectangle();
         param1.getGlobalRectangle(_loc4_);
         var _loc3_:_SafeCls_5986 = _SafeCls_5986(_window.parent);
         _loc3_.x = _loc4_.right - _window.width;
         _loc3_.y = _loc4_.bottom - _window.height;
         var _loc5_:Point = new Point();
         _loc3_.getGlobalPosition(_loc5_);
         if(_loc5_.x < 92)
         {
            var _loc2_:int = 92 - _loc5_.x;
            _loc3_.x += 0;
         }
         _loc3_.x = _loc4_.x;
         _loc3_.y = _loc4_.bottom - 35 - _window.height;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeStr_9106 = "_-eX"
 */
