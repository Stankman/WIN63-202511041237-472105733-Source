package com.sulake.habbo.inventory.effects
{
   import com.sulake.habbo.avatar._SafeCls_6231;
   import com.sulake.habbo.inventory.IThumbListDrawableItem;
   import com.sulake.habbo.inventory._SafeCls_5974;
   import com.sulake.habbo.ui.widget.memenu._SafeCls_6146;
   import flash.display.BitmapData;
   
   public class Effect implements _SafeCls_6146, IThumbListDrawableItem, _SafeCls_6231, _SafeCls_5974
   {
      
      private var _SafeStr_2391:int;
      
      private var _SafeStr_2802:int;
      
      private var _SafeStr_2567:int;
      
      private var _SafeStr_7566:int = 1;
      
      private var _SafeStr_8509:int;
      
      private var _SafeStr_2943:Boolean = false;
      
      private var _SafeStr_7283:Boolean = false;
      
      private var _SafeStr_8364:Boolean = false;
      
      private var _SafeStr_8944:Boolean = false;
      
      private var _SafeStr_7264:BitmapData;
      
      private var _SafeStr_9952:Date;
      
      public function Effect()
      {
         super();
      }
      
      public function get type() : int
      {
         return _SafeStr_2391;
      }
      
      public function get subType() : int
      {
         return _SafeStr_2802;
      }
      
      public function get duration() : int
      {
         return _SafeStr_2567;
      }
      
      public function get amountInInventory() : int
      {
         return _SafeStr_7566;
      }
      
      public function get isPermanent() : Boolean
      {
         return _SafeStr_2943;
      }
      
      public function get isActive() : Boolean
      {
         return _SafeStr_7283;
      }
      
      public function get isInUse() : Boolean
      {
         return _SafeStr_8944;
      }
      
      public function get isSelected() : Boolean
      {
         return _SafeStr_8364;
      }
      
      public function get icon() : BitmapData
      {
         return _SafeStr_7264;
      }
      
      public function get iconImage() : BitmapData
      {
         return _SafeStr_7264;
      }
      
      public function get secondsLeft() : int
      {
         var _loc1_:int = 0;
         if(_SafeStr_7283)
         {
            _loc1_ = _SafeStr_8509 - (new Date().valueOf() - _SafeStr_9952.valueOf()) / 1000;
            _loc1_ = Math.floor(_loc1_);
            if(_loc1_ < 0)
            {
               _loc1_ = 0;
            }
            return _loc1_;
         }
         return _SafeStr_8509;
      }
      
      public function set type(param1:int) : void
      {
         _SafeStr_2391 = param1;
      }
      
      public function set subType(param1:int) : void
      {
         _SafeStr_2802 = param1;
      }
      
      public function set duration(param1:int) : void
      {
         _SafeStr_2567 = param1;
      }
      
      public function set secondsLeft(param1:int) : void
      {
         _SafeStr_8509 = param1;
      }
      
      public function set isPermanent(param1:Boolean) : void
      {
         _SafeStr_2943 = param1;
      }
      
      public function set isSelected(param1:Boolean) : void
      {
         _SafeStr_8364 = param1;
      }
      
      public function set isInUse(param1:Boolean) : void
      {
         _SafeStr_8944 = param1;
      }
      
      public function set iconImage(param1:BitmapData) : void
      {
         _SafeStr_7264 = param1;
      }
      
      public function set amountInInventory(param1:int) : void
      {
         _SafeStr_7566 = param1;
      }
      
      public function set isActive(param1:Boolean) : void
      {
         if(param1 && !_SafeStr_7283)
         {
            _SafeStr_9952 = new Date();
         }
         _SafeStr_7283 = param1;
      }
      
      public function setOneEffectExpired() : void
      {
         _SafeStr_7566 = _SafeStr_7566 - 1;
         if(_SafeStr_7566 < 0)
         {
            _SafeStr_7566 = 0;
         }
         _SafeStr_8509 = _SafeStr_2567;
         _SafeStr_7283 = false;
         _SafeStr_8944 = false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5974 = "_-yz"
 * @identifier _SafeCls_6146 = "_-iB"
 * @identifier _SafeCls_6231 = "_-c1u"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2567 = "_-Ji"
 * @identifier _SafeStr_2802 = "_-61Q"
 * @identifier _SafeStr_2943 = "_-41s"
 * @identifier _SafeStr_7264 = "_-k17"
 * @identifier _SafeStr_7283 = "_-bY"
 * @identifier _SafeStr_7566 = "_-62J"
 * @identifier _SafeStr_8364 = "_-K1P"
 * @identifier _SafeStr_8509 = "_-Px"
 * @identifier _SafeStr_8944 = "_-lG"
 * @identifier _SafeStr_9952 = "_-Z14"
 */
