package com.sulake.habbo.avatar.animation
{
   import com.sulake.core.utils._SafeCls_58;
   import flash.geom.ColorTransform;
   
   public class AvatarDataContainer implements _SafeCls_6214
   {
      
      private var _SafeStr_9370:int;
      
      private var _SafeStr_9896:uint;
      
      private var _SafeStr_9623:uint;
      
      private var _SafeStr_7217:ColorTransform;
      
      private var _SafeStr_8517:uint;
      
      private var _r:uint;
      
      private var _g:uint;
      
      private var _b:uint;
      
      private var _SafeStr_9309:Number = 1;
      
      private var _SafeStr_9246:Number = 1;
      
      private var _SafeStr_9109:Number = 1;
      
      private var _SafeStr_7861:Number = 1;
      
      private var _SafeStr_8558:_SafeCls_58;
      
      private var _SafeStr_9666:Boolean = true;
      
      public function AvatarDataContainer(param1:XML)
      {
         super();
         _SafeStr_9370 = parseInt(param1.@ink);
         var _loc2_:String = String(param1.@foreground);
         _loc2_ = _loc2_.replace("#","");
         var _loc3_:String = String(param1.@background);
         _loc3_ = _loc3_.replace("#","");
         _SafeStr_9896 = parseInt(_loc2_,16);
         _SafeStr_9623 = parseInt(_loc3_,16);
         _SafeStr_8517 = parseInt(_loc2_,16);
         _r = _SafeStr_8517 >> 16 & 0xFF;
         _g = _SafeStr_8517 >> 8 & 0xFF;
         _b = _SafeStr_8517 >> 0 & 0xFF;
         _SafeStr_9309 = _r / 255 * 1;
         _SafeStr_9246 = _g / 255 * 1;
         _SafeStr_9109 = _b / 255 * 1;
         if(_SafeStr_9370 == 37)
         {
            _SafeStr_7861 = 0.5;
            _SafeStr_9666 = false;
         }
         _SafeStr_7217 = new ColorTransform(_SafeStr_9309,_SafeStr_9246,_SafeStr_9109,_SafeStr_7861);
         _SafeStr_8558 = generatePaletteMapForGrayscale(_SafeStr_9623,_SafeStr_9896);
      }
      
      public function get ink() : int
      {
         return _SafeStr_9370;
      }
      
      public function get colorTransform() : ColorTransform
      {
         return _SafeStr_7217;
      }
      
      public function get reds() : Array
      {
         return _SafeStr_8558.getValue("reds") as Array;
      }
      
      public function get greens() : Array
      {
         return _SafeStr_8558.getValue("greens") as Array;
      }
      
      public function get blues() : Array
      {
         return _SafeStr_8558.getValue("blues") as Array;
      }
      
      public function get alphas() : Array
      {
         return _SafeStr_8558.getValue("alphas") as Array;
      }
      
      public function get paletteIsGrayscale() : Boolean
      {
         return _SafeStr_9666;
      }
      
      private function generatePaletteMapForGrayscale(param1:uint, param2:uint) : _SafeCls_58
      {
         var _loc9_:int = 0;
         var _loc15_:* = param1 >> 24 & 0xFF;
         var _loc24_:* = param1 >> 16 & 0xFF;
         var _loc10_:* = param1 >> 8 & 0xFF;
         var _loc14_:* = param1 >> 0 & 0xFF;
         var _loc17_:* = param2 >> 24 & 0xFF;
         var _loc3_:* = param2 >> 16 & 0xFF;
         var _loc11_:* = param2 >> 8 & 0xFF;
         var _loc16_:* = param2 >> 0 & 0xFF;
         var _loc21_:Number = (_loc17_ - _loc15_) / 255;
         var _loc12_:Number = (_loc3_ - _loc24_) / 255;
         var _loc6_:Number = (_loc11_ - _loc10_) / 255;
         var _loc23_:Number = (_loc16_ - _loc14_) / 255;
         var _loc22_:_SafeCls_58 = new _SafeCls_58();
         var _loc19_:Array = [];
         var _loc8_:Array = [];
         var _loc13_:Array = [];
         var _loc20_:Array = [];
         var _loc4_:Number = _loc15_;
         var _loc18_:Number = _loc24_;
         var _loc7_:Number = _loc10_;
         var _loc5_:Number = _loc14_;
         _loc9_ = 0;
         while(_loc9_ < 256)
         {
            if(_loc18_ == _loc24_ && _loc7_ == _loc10_ && _loc5_ == _loc14_)
            {
               _loc4_ = 0;
            }
            _loc4_ += _loc21_;
            _loc18_ += _loc12_;
            _loc7_ += _loc6_;
            _loc5_ += _loc23_;
            _loc20_.push(_loc4_ << 24);
            _loc19_.push(_loc4_ << 24 | _loc18_ << 16 | _loc7_ << 8 | _loc5_);
            _loc8_.push(_loc4_ << 24 | _loc18_ << 16 | _loc7_ << 8 | _loc5_);
            _loc13_.push(_loc4_ << 24 | _loc18_ << 16 | _loc7_ << 8 | _loc5_);
            _loc9_++;
         }
         _loc22_.add("alphas",_loc19_);
         _loc22_.add("reds",_loc19_);
         _loc22_.add("greens",_loc8_);
         _loc22_.add("blues",_loc13_);
         return _loc22_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_6214 = "_-Qw"
 * @identifier _SafeStr_7217 = "_-l13"
 * @identifier _SafeStr_7861 = "_-715"
 * @identifier _SafeStr_8517 = "_-a1y"
 * @identifier _SafeStr_8558 = "_-L1c"
 * @identifier _SafeStr_9109 = "_-7"
 * @identifier _SafeStr_9246 = "_-lK"
 * @identifier _SafeStr_9309 = "_-322"
 * @identifier _SafeStr_9370 = "_-G2A"
 * @identifier _SafeStr_9623 = "_-t3"
 * @identifier _SafeStr_9666 = "_-Jh"
 * @identifier _SafeStr_9896 = "_-02K"
 */
