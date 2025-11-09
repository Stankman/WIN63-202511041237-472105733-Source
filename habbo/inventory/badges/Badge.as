package com.sulake.habbo.inventory.badges
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   
   public class Badge
   {
      
      public static var _SafeStr_8503:_SafeCls_5986;
      
      private static const THUMB_COLOR_NORMAL:int = 13421772;
      
      private static const THUMB_COLOR_UNSEEN:int = 10275685;
      
      private var _SafeStr_4000:Boolean = false;
      
      private var _SafeStr_2649:String;
      
      private var _SafeStr_8944:Boolean;
      
      private var _SafeStr_8364:Boolean;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_7308:_SafeCls_5959;
      
      private var _isUnseen:Boolean;
      
      private var _name:String;
      
      private var _desc:String;
      
      private var _SafeStr_6558:BadgesModel;
      
      public function Badge(param1:BadgesModel, param2:String, param3:String, param4:String, param5:Boolean)
      {
         super();
         _SafeStr_6558 = param1;
         _SafeStr_2649 = param2;
         _name = param3;
         _desc = param4;
         _isUnseen = param5;
         this.isSelected = false;
      }
      
      public function dispose() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get badgeId() : String
      {
         return _SafeStr_2649;
      }
      
      public function get badgeName() : String
      {
         return _name;
      }
      
      public function get badgeDescription() : String
      {
         return _desc;
      }
      
      public function get isInUse() : Boolean
      {
         return _SafeStr_8944;
      }
      
      public function get isSelected() : Boolean
      {
         return _SafeStr_8364;
      }
      
      public function get window() : _SafeCls_5986
      {
         if(!_SafeStr_4000)
         {
            initWindow();
         }
         return _window;
      }
      
      private function initWindow() : void
      {
         _window = _SafeStr_8503.clone() as _SafeCls_5986;
         _SafeCls_6241(_SafeCls_6062(_window.findChildByName("badge")).widget).badgeId = badgeId;
         _window.findChildByName("badge").visible = true;
         _SafeStr_7308 = _window.findChildByTag("BG_COLOR");
         _SafeStr_4000 = true;
         _window.procedure = itemEventProc;
      }
      
      private function itemEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:* = param1.type;
         if("WME_CLICK" === _loc3_)
         {
            _SafeStr_6558.setBadgeSelected(this.badgeId);
         }
      }
      
      public function set isInUse(param1:Boolean) : void
      {
         _SafeStr_8944 = param1;
      }
      
      public function set isSelected(param1:Boolean) : void
      {
         _SafeStr_8364 = param1;
         if(_SafeStr_7308 == null || _window == null)
         {
            return;
         }
         _SafeStr_7308.color = _isUnseen ? 10275685 : 13421772;
         _window.findChildByName("outline").visible = param1;
      }
      
      public function set isUnseen(param1:Boolean) : void
      {
         if(_isUnseen != param1)
         {
            _isUnseen = param1;
            this.isSelected = _SafeStr_8364;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafeStr_2649 = "_-vB"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_7308 = "_-N2V"
 * @identifier _SafeStr_8364 = "_-K1P"
 * @identifier _SafeStr_8503 = "_-Ep"
 * @identifier _SafeStr_8944 = "_-lG"
 */
