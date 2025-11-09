package com.sulake.habbo.avatar.animation
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.avatar.actions.ActiveActionData;
   import com.sulake.habbo.avatar.actions._SafeCls_6207;
   import com.sulake.habbo.avatar.actions._SafeCls_6170;
   
   public class AnimationLayerData implements _SafeCls_6150
   {
      
      public static const _SafeStr_10660:String = "bodypart";
      
      public static const _SafeStr_10750:String = "fx";
      
      private var _SafeStr_2485:String;
      
      private var _action:_SafeCls_6170;
      
      private var _animationFrame:int;
      
      private var _SafeStr_8974:int;
      
      private var _SafeStr_9072:int;
      
      private var _SafeStr_8698:int;
      
      private var _directionOffset:int;
      
      private var _SafeStr_2391:String;
      
      private var _SafeStr_2835:String;
      
      private var _items:_SafeCls_58 = new _SafeCls_58();
      
      public function AnimationLayerData(param1:XML, param2:String, param3:_SafeCls_6207)
      {
         super();
         _SafeStr_2485 = String(param1.@id);
         _animationFrame = parseInt(param1.@frame);
         _SafeStr_8974 = parseInt(param1.@dx);
         _SafeStr_9072 = parseInt(param1.@dy);
         _SafeStr_8698 = parseInt(param1.@dz);
         _directionOffset = parseInt(param1.@dd);
         _SafeStr_2391 = param2;
         _SafeStr_2835 = String(param1.@base);
         for each(var _loc5_ in param1.item)
         {
            _items[String(_loc5_.@id)] = String(_loc5_.@base);
         }
         var _loc4_:String = "";
         if(_SafeStr_2835 != "")
         {
            _loc4_ = String(baseAsInt());
         }
         if(param3 != null)
         {
            _action = new ActiveActionData(param3.state,base);
            _action.definition = param3;
         }
      }
      
      public function get items() : _SafeCls_58
      {
         return _items;
      }
      
      private function baseAsInt() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_2835.length)
         {
            _loc2_ += _SafeStr_2835.charCodeAt(_loc1_);
            _loc1_++;
         }
         return _loc2_;
      }
      
      public function get id() : String
      {
         return _SafeStr_2485;
      }
      
      public function get animationFrame() : int
      {
         return _animationFrame;
      }
      
      public function get dx() : int
      {
         return _SafeStr_8974;
      }
      
      public function get dy() : int
      {
         return _SafeStr_9072;
      }
      
      public function get dz() : int
      {
         return _SafeStr_8698;
      }
      
      public function get directionOffset() : int
      {
         return _directionOffset;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get base() : String
      {
         return _SafeStr_2835;
      }
      
      public function get action() : _SafeCls_6170
      {
         return _action;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_6150 = "_-Cs"
 * @identifier _SafeCls_6170 = "_-OV"
 * @identifier _SafeCls_6207 = "_-8M"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2835 = "_-G9"
 * @identifier _SafeStr_8698 = "_-I2Q"
 * @identifier _SafeStr_8974 = "_-TP"
 * @identifier _SafeStr_9072 = "_-71Q"
 * @identifier _SafeStr_10660 = "_-j13"
 * @identifier _SafeStr_10750 = "_-01A"
 */
