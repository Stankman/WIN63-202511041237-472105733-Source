package com.sulake.habbo.room.object.visualization.avatar.additions
{
   import com.sulake.habbo.room.object.visualization.avatar.AvatarVisualization;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   
   public class ExpressionAddition implements IExpressionAddition
   {
      
      protected var _SafeStr_2485:int;
      
      protected var _SafeStr_2347:AvatarVisualization;
      
      private var _SafeStr_2391:int = -1;
      
      public function ExpressionAddition(param1:int, param2:int, param3:AvatarVisualization)
      {
         super();
         _SafeStr_2391 = param2;
         _SafeStr_2485 = param1;
         _SafeStr_2347 = param3;
      }
      
      public function get type() : int
      {
         return _SafeStr_2391;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2347 == null;
      }
      
      public function dispose() : void
      {
         _SafeStr_2347 = null;
      }
      
      public function update(param1:IRoomObjectSprite, param2:Number) : void
      {
      }
      
      public function animate(param1:IRoomObjectSprite) : Boolean
      {
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2347 = "_-t17"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2485 = "_-O1N"
 */
