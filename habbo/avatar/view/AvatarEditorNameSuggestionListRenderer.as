package com.sulake.habbo.avatar.view
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.habbo.avatar.HabboAvatarEditorManager;
   import flash.geom.Rectangle;
   
   public class AvatarEditorNameSuggestionListRenderer
   {
      
      private const MARGIN_X:int = 5;
      
      private const MARGIN_Y:int = 5;
      
      private var _SafeStr_2590:HabboAvatarEditorManager;
      
      private var _offsetX:int;
      
      private var _offsetY:int;
      
      private var _SafeStr_10097:int = 0;
      
      private var _SafeStr_8468:Rectangle = null;
      
      public function AvatarEditorNameSuggestionListRenderer(param1:HabboAvatarEditorManager)
      {
         super();
         this._SafeStr_2590 = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_2590 = null;
      }
      
      public function render(param1:Array, param2:_SafeCls_5986) : int
      {
         var _loc7_:_SafeCls_5959 = null;
         while(param2.numChildren > 0)
         {
            _loc7_ = param2.removeChildAt(0);
            _loc7_.dispose();
         }
         param2.parent.invalidate();
         _SafeStr_10097 = 0;
         _offsetX = 0;
         _offsetY = 0;
         _SafeStr_8468 = param2.rectangle;
         _SafeStr_8468.height = 150;
         var _loc5_:int = 0;
         while(0 < param1.length)
         {
            var _loc4_:ITextWindow = createItem(param1[0] as String);
            if(fit(null))
            {
               param2.addChild(null);
            }
            else
            {
               null.dispose();
            }
            _loc5_++;
         }
         var _loc6_:int = param2.numChildren;
         if(_loc6_ == 0)
         {
            return 0;
         }
         var _loc3_:_SafeCls_5959 = param2.getChildAt(param2.numChildren - 1);
         return _loc3_.bottom;
      }
      
      private function fit(param1:_SafeCls_5959) : Boolean
      {
         if(param1.width > _SafeStr_8468.width || param1.width < 2)
         {
            return false;
         }
         if(_offsetY + param1.height > _SafeStr_8468.height)
         {
            return false;
         }
         if(_offsetX + param1.width > _SafeStr_8468.width)
         {
            _offsetX = 0;
            _offsetY += param1.height + 5;
            return fit(param1);
         }
         param1.x += _offsetX;
         param1.y += _offsetY;
         _offsetX += param1.width + 5;
         return true;
      }
      
      private function createItem(param1:String) : ITextWindow
      {
         var _loc2_:ITextWindow = _SafeStr_2590.windowManager.buildFromXML(XML(HabboAvatarEditorCom.avatar_editor_name_change_item)) as ITextWindow;
         if(_loc2_ == null)
         {
            return null;
         }
         _loc2_.text = param1;
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2590 = "_-H1t"
 * @identifier _SafeStr_8468 = "_-K1n"
 * @identifier _SafeStr_10097 = "_-31a"
 */
