package com.sulake.habbo.quest
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components._SafeCls_6139;
   import flash.display.BitmapData;
   
   public class Animation implements _SafeCls_47
   {
      
      private var _SafeStr_6617:_SafeCls_6139;
      
      private var _SafeStr_7796:int;
      
      private var _SafeStr_7792:Boolean;
      
      private var _SafeStr_6664:Array = [];
      
      public function Animation(param1:_SafeCls_6139)
      {
         super();
         _SafeStr_6617 = param1;
         _SafeStr_6617.visible = false;
         if(param1.bitmap == null)
         {
            param1.bitmap = new BitmapData(param1.width,param1.height,true,0);
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_6617 = null;
         if(_SafeStr_6664)
         {
            for each(var _loc1_ in _SafeStr_6664)
            {
               _loc1_.dispose();
            }
            _SafeStr_6664 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_6617 == null;
      }
      
      public function addObject(param1:AnimationObject) : void
      {
         _SafeStr_6664.push(param1);
      }
      
      public function stop() : void
      {
         _SafeStr_7792 = false;
         _SafeStr_6617.visible = false;
      }
      
      public function restart() : void
      {
         _SafeStr_7796 = 0;
         _SafeStr_7792 = true;
         for each(var _loc1_ in _SafeStr_6664)
         {
            _loc1_.onAnimationStart();
         }
         draw();
         _SafeStr_6617.visible = true;
      }
      
      public function update(param1:uint) : void
      {
         if(_SafeStr_7792)
         {
            _SafeStr_7796 += param1;
            draw();
         }
      }
      
      private function draw() : void
      {
         var _loc1_:Boolean = false;
         var _loc3_:BitmapData = null;
         _SafeStr_6617.bitmap.fillRect(_SafeStr_6617.bitmap.rect,0);
         if(_SafeStr_7792)
         {
            _loc1_ = false;
            for each(var _loc2_ in _SafeStr_6664)
            {
               if(!_loc2_.isFinished(_SafeStr_7796))
               {
                  _loc1_ = true;
                  _loc3_ = _loc2_.getBitmap(_SafeStr_7796);
                  if(_loc3_ != null)
                  {
                     _SafeStr_6617.bitmap.copyPixels(_loc3_,_loc3_.rect,_loc2_.getPosition(_SafeStr_7796));
                  }
               }
            }
         }
         _SafeStr_6617.invalidate();
         _SafeStr_7792 = _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_6617 = "_-1R"
 * @identifier _SafeStr_6664 = "_-62R"
 * @identifier _SafeStr_7792 = "_-F2S"
 * @identifier _SafeStr_7796 = "_-d17"
 */
