package com.sulake.habbo.avatar.structure.figure
{
   import flash.geom.ColorTransform;
   
   public class PartColor implements IPartColor
   {
      
      private var _SafeStr_2485:int;
      
      private var _index:int;
      
      private var _SafeStr_3333:int;
      
      private var _SafeStr_3695:Boolean = false;
      
      private var _SafeStr_8517:uint;
      
      private var _r:uint;
      
      private var _g:uint;
      
      private var _b:uint;
      
      private var _SafeStr_9309:Number;
      
      private var _SafeStr_9246:Number;
      
      private var _SafeStr_9109:Number;
      
      private var _SafeStr_7217:ColorTransform;
      
      public function PartColor(param1:XML)
      {
         super();
         _SafeStr_2485 = parseInt(param1.@id);
         _index = parseInt(param1.@index);
         _SafeStr_3333 = parseInt(param1.@club);
         _SafeStr_3695 = Boolean(parseInt(param1.@selectable));
         var _loc2_:String = param1.text();
         _SafeStr_8517 = parseInt(_loc2_,16);
         _r = _SafeStr_8517 >> 16 & 0xFF;
         _g = _SafeStr_8517 >> 8 & 0xFF;
         _b = _SafeStr_8517 >> 0 & 0xFF;
         _SafeStr_9309 = _r / 255 * 1;
         _SafeStr_9246 = _g / 255 * 1;
         _SafeStr_9109 = _b / 255 * 1;
         _SafeStr_7217 = new ColorTransform(_SafeStr_9309,_SafeStr_9246,_SafeStr_9109);
      }
      
      public function get colorTransform() : ColorTransform
      {
         return _SafeStr_7217;
      }
      
      public function get redMultiplier() : Number
      {
         return _SafeStr_9309;
      }
      
      public function get greenMultiplier() : Number
      {
         return _SafeStr_9246;
      }
      
      public function get blueMultiplier() : Number
      {
         return _SafeStr_9109;
      }
      
      public function get rgb() : uint
      {
         return _SafeStr_8517;
      }
      
      public function get r() : uint
      {
         return _r;
      }
      
      public function get g() : uint
      {
         return _g;
      }
      
      public function get b() : uint
      {
         return _b;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get index() : int
      {
         return _index;
      }
      
      public function get clubLevel() : int
      {
         return _SafeStr_3333;
      }
      
      public function get isSelectable() : Boolean
      {
         return _SafeStr_3695;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_3333 = "_-l1B"
 * @identifier _SafeStr_3695 = "_-Z1r"
 * @identifier _SafeStr_7217 = "_-l13"
 * @identifier _SafeStr_8517 = "_-a1y"
 * @identifier _SafeStr_9109 = "_-7"
 * @identifier _SafeStr_9246 = "_-lK"
 * @identifier _SafeStr_9309 = "_-322"
 */
