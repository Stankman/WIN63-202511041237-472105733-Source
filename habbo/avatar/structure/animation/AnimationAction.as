package com.sulake.habbo.avatar.structure.animation
{
   import com.sulake.core.utils._SafeCls_58;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class AnimationAction
   {
      
      public static const DEFAULT_OFFSET:Point = new Point(0,0);
      
      private var _SafeStr_2485:String;
      
      private var _SafeStr_8885:Dictionary;
      
      private var _SafeStr_9232:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_7152:int;
      
      private var _SafeStr_7272:Array;
      
      public function AnimationAction(param1:XML)
      {
         super();
         _SafeStr_2485 = String(param1.@id);
         _SafeStr_8885 = new Dictionary();
         for each(var _loc8_ in param1.part)
         {
            var _loc10_:AnimationActionPart = new AnimationActionPart(_loc8_);
            _SafeStr_8885[String(_loc8_["set-type"])] = null;
            _SafeStr_7152 = Math.max(_SafeStr_7152,null.frames.length);
         }
         _SafeStr_7272 = [];
         for each(var _loc2_ in param1.offsets.frame)
         {
            var _loc5_:int = parseInt(_loc2_.@id);
            _SafeStr_7152 = Math.max(_SafeStr_7152,0);
            var _loc12_:_SafeCls_58 = new _SafeCls_58();
            _SafeStr_9232[0] = null;
            for each(var _loc9_ in _loc2_.directions.direction)
            {
               var _loc6_:int = parseInt(_loc9_.@id);
               var _loc4_:_SafeCls_58 = new _SafeCls_58();
               null[0] = null;
               for each(var _loc7_ in _loc9_.bodypart)
               {
                  var _loc11_:String = String(_loc7_.@id);
                  var _loc13_:int = _loc7_.hasOwnProperty("@dx") ? parseInt(_loc7_.@dx) : 0;
                  var _loc14_:int = _loc7_.hasOwnProperty("@dy") ? parseInt(_loc7_.@dy) : 0;
                  null[null] = new Point(0,0);
               }
            }
            _SafeStr_7272.push(0);
            var _loc3_:int = parseInt(_loc2_.@repeats);
         }
      }
      
      public function getPart(param1:String) : AnimationActionPart
      {
         return _SafeStr_8885[param1] as AnimationActionPart;
      }
      
      public function get id() : String
      {
         return _SafeStr_2485;
      }
      
      public function get parts() : Dictionary
      {
         return _SafeStr_8885;
      }
      
      public function get frameCount() : int
      {
         return _SafeStr_7152;
      }
      
      public function getFrameBodyPartOffset(param1:int, param2:int, param3:String) : Point
      {
         var _loc7_:int = param2 % _SafeStr_7272.length;
         var _loc4_:int = int(_SafeStr_7272[_loc7_]);
         var _loc5_:_SafeCls_58 = _SafeStr_9232[_loc4_];
         if(_loc5_)
         {
            var _loc6_:_SafeCls_58 = _loc5_[param1];
            if(_loc6_)
            {
               var _loc8_:Point = null[param3];
            }
         }
         return DEFAULT_OFFSET;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_7152 = "_-9K"
 * @identifier _SafeStr_7272 = "_-Fm"
 * @identifier _SafeStr_8885 = "_-02a"
 * @identifier _SafeStr_9232 = "_-b1n"
 */
