package com.sulake.habbo.catalog.collectibles.renderer
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.collectibles.CollectiblesController;
   import com.sulake.habbo.catalog.collectibles.IRenderableCollectibleItem;
   import com.sulake.habbo.catalog.collectibles.tabs.subviews.CollectibleProductPreviewer;
   
   public class AbstractCollectibleItemRenderer
   {
      
      protected var _SafeStr_2452:CollectiblesController;
      
      private var _SafeStr_2448:IRenderableCollectibleItem;
      
      private var _SafeStr_7395:_SafeCls_5986;
      
      private var _SafeStr_8230:CollectibleProductPreviewer;
      
      private var _active:Boolean = false;
      
      private var _SafeStr_8115:Boolean = false;
      
      public function AbstractCollectibleItemRenderer(param1:CollectiblesController, param2:IRenderableCollectibleItem, param3:_SafeCls_5986)
      {
         super();
         _SafeStr_2452 = param1;
         _SafeStr_2448 = param2;
         _SafeStr_7395 = param3;
         _SafeStr_7395.addEventListener("WME_CLICK",onClick);
         _SafeStr_7395.addEventListener("WME_OVER",onOver);
         _SafeStr_7395.addEventListener("WME_OUT",onOut);
         _SafeStr_8230 = new CollectibleProductPreviewer(bitmapWindow,badgeImageWindow,petImageWindow,unknownImageWindow);
         _SafeStr_2452.previewIcon(_SafeStr_2448,_SafeStr_8230);
         updateVisuals();
         updateColoring();
      }
      
      public function updateVisuals() : void
      {
      }
      
      protected function onClick(param1:WindowMouseEvent) : void
      {
      }
      
      private function updateColoring() : void
      {
         var _loc2_:Object = isComplete ? completeColoring() : incompleteColoring();
         var _loc1_:Object = _SafeStr_8115 ? _loc2_.hovered : (_active ? _loc2_.active : _loc2_.normal);
         borderOutline.color = _loc1_.outline;
         borderBackground.color = _loc1_.background;
      }
      
      protected function incompleteColoring() : Object
      {
         return {
            "active":{
               "background":15132390,
               "outline":16777215
            },
            "hovered":{
               "background":14409183,
               "outline":16119544
            },
            "normal":{
               "background":13159891,
               "outline":9412017
            }
         };
      }
      
      protected function completeColoring() : Object
      {
         return {
            "active":{
               "background":14872032,
               "outline":16777215
            },
            "hovered":{
               "background":14346200,
               "outline":16119544
            },
            "normal":{
               "background":13820623,
               "outline":8823170
            }
         };
      }
      
      protected function get isComplete() : Boolean
      {
         return _SafeStr_2448.amount > 0;
      }
      
      public function activate() : void
      {
         _active = true;
         updateColoring();
      }
      
      public function deactivate() : void
      {
         _active = false;
         updateColoring();
      }
      
      private function onOut(param1:WindowMouseEvent) : void
      {
         _SafeStr_8115 = false;
         updateColoring();
      }
      
      private function onOver(param1:WindowMouseEvent) : void
      {
         _SafeStr_8115 = true;
         updateColoring();
      }
      
      public function dispose() : void
      {
         if(_SafeStr_7395)
         {
            _SafeStr_7395.dispose();
            _SafeStr_7395 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      public function get renderableItem() : IRenderableCollectibleItem
      {
         return _SafeStr_2448;
      }
      
      public function get container() : _SafeCls_5986
      {
         return _SafeStr_7395;
      }
      
      protected function get borderOutline() : _SafeCls_6057
      {
         return null;
      }
      
      protected function get borderBackground() : _SafeCls_6057
      {
         return null;
      }
      
      protected function get amountText() : ITextWindow
      {
         return null;
      }
      
      protected function get amountTextBorder() : _SafeCls_6057
      {
         return null;
      }
      
      protected function get bitmapWindow() : _SafeCls_6139
      {
         return null;
      }
      
      protected function get unknownImageWindow() : IStaticBitmapWrapperWindow
      {
         return null;
      }
      
      protected function get badgeImageWindow() : _SafeCls_6062
      {
         return null;
      }
      
      protected function get petImageWindow() : _SafeCls_6062
      {
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2448 = "_-zf"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_7395 = "_-Mv"
 * @identifier _SafeStr_8115 = "_-X16"
 * @identifier _SafeStr_8230 = "_-n1P"
 */
