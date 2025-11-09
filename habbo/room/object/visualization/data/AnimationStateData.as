package com.sulake.habbo.room.object.visualization.data
{
   public class AnimationStateData
   {
      
      private var _SafeStr_9336:int = -1;
      
      private var _SafeStr_9757:int = 0;
      
      private var _SafeStr_8182:Boolean = false;
      
      private var _SafeStr_6837:int = 0;
      
      private var _SafeStr_6788:Array = [];
      
      private var _SafeStr_7557:Array = [];
      
      private var _SafeStr_7644:Array = [];
      
      private var _SafeStr_7385:int = 0;
      
      public function AnimationStateData()
      {
         super();
      }
      
      public function get animationOver() : Boolean
      {
         return _SafeStr_8182;
      }
      
      public function set animationOver(param1:Boolean) : void
      {
         _SafeStr_8182 = param1;
      }
      
      public function get frameCounter() : int
      {
         return _SafeStr_6837;
      }
      
      public function set frameCounter(param1:int) : void
      {
         _SafeStr_6837 = param1;
      }
      
      public function get animationId() : int
      {
         return _SafeStr_9336;
      }
      
      public function set animationId(param1:int) : void
      {
         if(param1 != _SafeStr_9336)
         {
            _SafeStr_9336 = param1;
            resetAnimationFrames(false);
         }
      }
      
      public function get animationAfterTransitionId() : int
      {
         return _SafeStr_9757;
      }
      
      public function set animationAfterTransitionId(param1:int) : void
      {
         _SafeStr_9757 = param1;
      }
      
      public function dispose() : void
      {
         recycleFrames();
         _SafeStr_6788 = null;
         _SafeStr_7557 = null;
         _SafeStr_7644 = null;
      }
      
      public function setLayerCount(param1:int) : void
      {
         _SafeStr_7385 = param1;
         resetAnimationFrames();
      }
      
      public function resetAnimationFrames(param1:Boolean = true) : void
      {
         if(param1 || _SafeStr_6788 == null)
         {
            recycleFrames();
            _SafeStr_6788 = [];
         }
         _SafeStr_7557 = [];
         _SafeStr_7644 = [];
         _SafeStr_8182 = false;
         _SafeStr_6837 = 0;
         var _loc2_:int = 0;
         while(0 < _SafeStr_7385)
         {
            if(param1 || _SafeStr_6788.length <= 0)
            {
               _SafeStr_6788[0] = null;
            }
            else
            {
               var _loc3_:AnimationFrame = _SafeStr_6788[0];
            }
            _SafeStr_7557[0] = false;
            _SafeStr_7644[0] = false;
            _loc2_++;
         }
      }
      
      private function recycleFrames() : void
      {
         if(_SafeStr_6788 != null)
         {
            for each(var _loc1_ in _SafeStr_6788)
            {
               if(_loc1_ != null)
               {
                  _loc1_.recycle();
               }
            }
         }
      }
      
      public function getFrame(param1:int) : AnimationFrame
      {
         if(param1 >= 0 && param1 < _SafeStr_7385)
         {
            return _SafeStr_6788[param1];
         }
         return null;
      }
      
      public function setFrame(param1:int, param2:AnimationFrame) : void
      {
         var _loc3_:AnimationFrame = null;
         if(param1 >= 0 && param1 < _SafeStr_7385)
         {
            _loc3_ = _SafeStr_6788[param1];
            if(_loc3_ != null)
            {
               _loc3_.recycle();
            }
            _SafeStr_6788[param1] = param2;
         }
      }
      
      public function getAnimationPlayed(param1:int) : Boolean
      {
         if(param1 >= 0 && param1 < _SafeStr_7385)
         {
            return _SafeStr_7644[param1];
         }
         return true;
      }
      
      public function setAnimationPlayed(param1:int, param2:Boolean) : void
      {
         if(param1 >= 0 && param1 < _SafeStr_7385)
         {
            _SafeStr_7644[param1] = param2;
         }
      }
      
      public function getLastFramePlayed(param1:int) : Boolean
      {
         if(param1 >= 0 && param1 < _SafeStr_7385)
         {
            return _SafeStr_7557[param1];
         }
         return true;
      }
      
      public function setLastFramePlayed(param1:int, param2:Boolean) : void
      {
         if(param1 >= 0 && param1 < _SafeStr_7385)
         {
            _SafeStr_7557[param1] = param2;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6788 = "_-V1k"
 * @identifier _SafeStr_6837 = "_-Dn"
 * @identifier _SafeStr_7385 = "_-lz"
 * @identifier _SafeStr_7557 = "_-Fg"
 * @identifier _SafeStr_7644 = "_-G1f"
 * @identifier _SafeStr_8182 = "_-k1M"
 * @identifier _SafeStr_9336 = "_-31O"
 * @identifier _SafeStr_9757 = "_-LE"
 */
