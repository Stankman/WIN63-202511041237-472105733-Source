package com.sulake.habbo.ui.widget.effects
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler._SafeCls_6276;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.memenu._SafeCls_6146;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.geom.Rectangle;
   
   public class EffectsWidget extends RoomWidgetBase
   {
      
      private static const LIST_HEIGHT_MAX:int = 320;
      
      private static const LIST_HEIGHT_MIN:int = 48;
      
      private static const TOOLBAR_MARGIN:int = 2;
      
      private var _SafeStr_6543:_SafeCls_5986;
      
      private var _SafeStr_2134:IScrollableListWindow;
      
      private var _SafeStr_7076:_SafeCls_58;
      
      public function EffectsWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55)
      {
         super(param1,param2,param3);
         this.handler.widget = this;
         _SafeStr_7076 = new _SafeCls_58();
      }
      
      public function get handler() : _SafeCls_6276
      {
         return _SafeStr_6562 as _SafeCls_6276;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_7076)
         {
            for each(var _loc1_ in _SafeStr_7076)
            {
               _loc1_.dispose();
            }
            _SafeStr_7076.dispose();
            _SafeStr_7076 = null;
         }
         _SafeStr_2134 = null;
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         super.dispose();
      }
      
      public function open() : void
      {
         var _loc2_:XmlAsset = null;
         if(!_SafeStr_6543)
         {
            _loc2_ = assets.getAssetByName("effects_widget") as XmlAsset;
            _SafeStr_6543 = windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_5986;
            var _loc1_:Rectangle = handler.container.toolbar.getRect();
            _SafeStr_6543.x = null.right + 2;
            _SafeStr_6543.y = null.bottom - _SafeStr_6543.height;
            _SafeStr_2134 = _SafeStr_6543.findChildByName("list") as IScrollableListWindow;
            var _loc3_:_SafeCls_5959 = _SafeStr_6543.findChildByName("close");
            null.addEventListener("WME_CLICK",onClose);
         }
         update();
         _SafeStr_6543.visible = true;
      }
      
      public function update() : void
      {
         var _loc1_:EffectView = null;
         var _loc4_:int = 0;
         var _loc2_:Array = this.handler.container.inventory.getAvatarEffects();
         for each(var _loc3_ in _loc2_)
         {
            _loc1_ = _SafeStr_7076.getValue(_loc3_.type) as EffectView;
            if(_loc1_)
            {
               _loc1_.update();
            }
            else
            {
               _loc1_ = new EffectView(this,_loc3_);
               _SafeStr_7076.add(_loc3_.type,_loc1_);
               _SafeStr_2134.addListItem(_loc1_.window);
            }
         }
         _loc4_ = _SafeStr_7076.length - 1;
         while(_loc4_ >= 0)
         {
            _loc1_ = _SafeStr_7076.getWithIndex(_loc4_);
            if(_loc2_.indexOf(_loc1_.effect) == -1)
            {
               _SafeStr_2134.removeListItem(_loc1_.window);
               _SafeStr_7076.remove(_SafeStr_7076.getKey(_loc4_));
               _loc1_.dispose();
            }
            _loc4_--;
         }
         var _loc5_:int = int(_SafeStr_2134.scrollableRegion.height);
         _SafeStr_2134.height = Math.max(Math.min(_loc5_,320),48);
         _SafeStr_6543.findChildByName("no_effects").visible = _loc2_.length == 0;
      }
      
      public function selectEffect(param1:int, param2:Boolean) : void
      {
         if(param2)
         {
            handler.container.inventory.setEffectDeselected(param1);
         }
         else
         {
            handler.container.inventory.setEffectSelected(param1);
         }
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         _SafeStr_6543.visible = false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6146 = "_-iB"
 * @identifier _SafeCls_6276 = "_-22q"
 * @identifier _SafeStr_2134 = "_-q1N"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_7076 = "_-vJ"
 */
