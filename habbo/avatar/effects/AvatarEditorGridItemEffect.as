package com.sulake.habbo.avatar.effects
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.avatar._SafeCls_6231;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   
   public class AvatarEditorGridItemEffect
   {
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_7308:_SafeCls_5959;
      
      private var _SafeStr_8364:Boolean = false;
      
      private var _SafeStr_9272:_SafeCls_6231;
      
      public function AvatarEditorGridItemEffect(param1:_SafeCls_6231, param2:_SafeCls_4295, param3:_SafeCls_55)
      {
         super();
         _window = _SafeCls_5986(param2.buildFromXML(param3.getAssetByName("avatar_editor_effect_griditem_xml").content as XML));
         _SafeStr_7308 = _window.findChildByTag("BG_COLOR");
         _SafeStr_9272 = param1;
         if(param1 != null)
         {
            bitmap = param1.icon;
            amount = param1.amountInInventory;
            if(param1.isPermanent)
            {
               setSecondsLeft(param1.duration,param1.duration);
            }
            else if(param1.isActive)
            {
               setSecondsLeft(param1.secondsLeft,param1.duration);
            }
         }
         else
         {
            bitmap = BitmapData(param2.assets.getAssetByName("avatar_editor_generic_remove_selection").content);
            amount = 1;
         }
         selected = false;
         _window.addEventListener("WME_OVER",onMouseOver);
         _window.addEventListener("WME_OUT",onMousetOut);
      }
      
      public function get effectType() : int
      {
         return _SafeStr_9272 != null ? _SafeStr_9272.type : -1;
      }
      
      private function onMousetOut(param1:WindowMouseEvent) : void
      {
         if(!_SafeStr_8364)
         {
            _SafeStr_7308.visible = false;
         }
         _SafeStr_7308.blend = 1;
      }
      
      private function onMouseOver(param1:WindowMouseEvent) : void
      {
         if(!_SafeStr_8364)
         {
            _SafeStr_7308.visible = true;
            _SafeStr_7308.blend = 0.5;
         }
      }
      
      public function get window() : _SafeCls_5959
      {
         return _window;
      }
      
      public function set selected(param1:Boolean) : void
      {
         _SafeStr_8364 = param1;
         _SafeStr_7308.visible = _SafeStr_8364;
         _SafeStr_7308.blend = 1;
      }
      
      private function set bitmap(param1:BitmapData) : void
      {
         _SafeCls_6139(_window.findChildByName("bitmap")).bitmap = param1;
      }
      
      private function set amount(param1:int) : void
      {
         var _loc2_:_SafeCls_5986 = _SafeCls_5986(_window.findChildByName("effect_amount_bg1"));
         var _loc3_:ITextWindow = ITextWindow(_window.findChildByName("effect_amount"));
         _loc2_.visible = param1 > 1;
         _loc3_.text = param1.toString();
      }
      
      private function setSecondsLeft(param1:int, param2:int) : void
      {
         _window.findChildByName("duration_container").visible = true;
         var _loc5_:_SafeCls_6139 = _SafeCls_6139(_window.findChildByName("progress_bar"));
         var _loc3_:BitmapData = new BitmapData(_loc5_.width,_loc5_.height,false,0);
         var _loc4_:Rectangle = new Rectangle(0,0,int(_loc3_.width * (param1 / param2)),_loc3_.height);
         _loc3_.fillRect(_loc4_,2146080);
         _loc5_.bitmap = _loc3_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6231 = "_-c1u"
 * @identifier _SafeStr_7308 = "_-N2V"
 * @identifier _SafeStr_8364 = "_-K1P"
 * @identifier _SafeStr_9272 = "_-B2R"
 */
