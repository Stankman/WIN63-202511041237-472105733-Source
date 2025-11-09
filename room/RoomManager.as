package com.sulake.room
{
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.iid.*;
   import com.sulake.room.events.RoomContentLoadedEvent;
   import com.sulake.room.exceptions.RoomManagerException;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectController;
   import com.sulake.room.object.IRoomObjectVisualizationFactory;
   import com.sulake.room.object.logic.IRoomObjectEventHandler;
   import com.sulake.room.object.visualization.IRoomObjectGraphicVisualization;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   import com.sulake.room.object.visualization.utils._SafeCls_5984;
   import flash.utils.getTimer;
   
   public class RoomManager extends _SafeCls_54 implements IRoomManager, IRoomInstanceContainer
   {
      
      public static const ROOM_MANAGER_ERROR:int = -1;
      
      public static const ROOM_MANAGER_LOADING:int = 0;
      
      public static const ROOM_MANAGER_LOADED:int = 1;
      
      public static const ROOM_MANAGER_INITIALIZING:int = 2;
      
      public static const ROOM_MANAGER_INITIALIZED:int = 3;
      
      private static const CONTENT_PROCESSING_TIME_LIMIT_MILLISECONDS:int = 40;
      
      private var _rooms:_SafeCls_58;
      
      private var _SafeStr_6608:IRoomContentLoader;
      
      private var _SafeStr_7498:Vector.<String>;
      
      private var _SafeStr_7505:Vector.<int>;
      
      private var _SafeStr_8024:int;
      
      private var _SafeStr_2200:IRoomManagerListener;
      
      private var _objectFactory:IRoomObjectFactory = null;
      
      private var _visualizationFactory:IRoomObjectVisualizationFactory = null;
      
      private var _SafeStr_2288:int = 0;
      
      private var _SafeStr_8234:XML = null;
      
      private var _SafeStr_8337:Vector.<String> = new Vector.<String>();
      
      private var _skipContentProcessingForNextFrame:Boolean = false;
      
      private var _SafeStr_10024:Boolean = true;
      
      private var _disposed:Boolean = false;
      
      public function RoomManager(param1:_SafeCls_65, param2:uint = 0)
      {
         super(param1,param2);
         _rooms = new _SafeCls_58();
         _SafeStr_7498 = new Vector.<String>();
         _SafeStr_7505 = new Vector.<int>();
         events.addEventListener("RCLE_SUCCESS",onContentLoaded);
         events.addEventListener("RCLE_FAILURE",onContentLoaded);
         events.addEventListener("RCLE_CANCEL",onContentLoaded);
      }
      
      override public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function set limitContentProcessing(param1:Boolean) : void
      {
         _SafeStr_10024 = param1;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDRoomObjectFactory(),function(param1:IRoomObjectFactory):void
         {
            _objectFactory = param1;
         }),new ComponentDependency(new IIDRoomObjectVisualizationFactory(),function(param1:IRoomObjectVisualizationFactory):void
         {
            _visualizationFactory = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         _SafeStr_2288 = 1;
         if(_SafeStr_8234 != null)
         {
            var _loc1_:XML = _SafeStr_8234;
            _SafeStr_8234 = null;
            initialize(null,_SafeStr_2200);
         }
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_rooms != null)
         {
            for each(var _loc1_ in _rooms)
            {
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
               }
            }
            _rooms.dispose();
            _rooms = null;
         }
         _SafeStr_2200 = null;
         _SafeStr_7498 = null;
         _SafeStr_7505 = null;
         _SafeStr_6608 = null;
         super.dispose();
      }
      
      public function initialize(param1:XML, param2:IRoomManagerListener) : Boolean
      {
         if(_SafeStr_2288 == 0)
         {
            if(_SafeStr_8234 != null)
            {
               return false;
            }
            _SafeStr_8234 = param1;
            _SafeStr_2200 = param2;
            return true;
         }
         if(_SafeStr_2288 >= 2)
         {
            return false;
         }
         if(param1 == null)
         {
            return false;
         }
         if(_SafeStr_6608 == null)
         {
            return false;
         }
         _SafeStr_8024 = 50;
         _SafeStr_2200 = param2;
         var _loc3_:Array = _SafeStr_6608.getPlaceHolderTypes();
         var _loc4_:int = 0;
         while(0 < _loc3_.length)
         {
            var _loc5_:String = _loc3_[0];
            if(_SafeStr_7498.indexOf(null) < 0)
            {
               _SafeStr_6608.loadObjectContent(null,events);
               _SafeStr_7498.push(null);
            }
            _loc4_++;
         }
         _SafeStr_2288 = 2;
         return true;
      }
      
      public function setContentLoader(param1:IRoomContentLoader) : void
      {
         if(_SafeStr_6608 != null)
         {
            _SafeStr_6608.dispose();
         }
         _SafeStr_6608 = param1;
      }
      
      public function addObjectUpdateCategory(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:RoomInstance = null;
         var _loc2_:int = int(_SafeStr_7505.indexOf(param1));
         if(_loc2_ >= 0)
         {
            return;
         }
         _SafeStr_7505.push(param1);
         _loc3_ = _rooms.length - 1;
         while(_loc3_ >= 0)
         {
            _loc4_ = _rooms.getWithIndex(_loc3_) as RoomInstance;
            if(_loc4_ != null)
            {
               _loc4_.addObjectUpdateCategory(param1);
            }
            _loc3_--;
         }
      }
      
      public function removeObjectUpdateCategory(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:RoomInstance = null;
         var _loc2_:int = int(_SafeStr_7505.indexOf(param1));
         if(_loc2_ < 0)
         {
            return;
         }
         _SafeStr_7505.splice(_loc2_,1);
         _loc3_ = _rooms.length - 1;
         while(_loc3_ >= 0)
         {
            _loc4_ = _rooms.getWithIndex(_loc3_) as RoomInstance;
            if(_loc4_ != null)
            {
               _loc4_.removeObjectUpdateCategory(param1);
            }
            _loc3_--;
         }
      }
      
      public function createRoom(param1:String, param2:XML) : IRoomInstance
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(_SafeStr_2288 < 3)
         {
            throw new RoomManagerException();
         }
         if(_rooms.getValue(param1) != null)
         {
            return null;
         }
         var _loc5_:RoomInstance = new RoomInstance(param1,this);
         _rooms.add(param1,_loc5_);
         _loc3_ = _SafeStr_7505.length - 1;
         while(_loc3_ >= 0)
         {
            _loc4_ = _SafeStr_7505[_loc3_];
            _loc5_.addObjectUpdateCategory(_loc4_);
            _loc3_--;
         }
         return _loc5_;
      }
      
      public function getRoom(param1:String) : IRoomInstance
      {
         return _rooms.getValue(param1) as IRoomInstance;
      }
      
      public function getRoomWithIndex(param1:int) : IRoomInstance
      {
         return _rooms.getWithIndex(param1);
      }
      
      public function getRoomCount() : int
      {
         return _rooms.length;
      }
      
      public function disposeRoom(param1:String) : Boolean
      {
         var _loc2_:IRoomInstance = _rooms.remove(param1) as IRoomInstance;
         if(_loc2_ != null)
         {
            _loc2_.dispose();
            return true;
         }
         return false;
      }
      
      public function createRoomObject(param1:String, param2:int, param3:String, param4:int) : IRoomObject
      {
         if(_SafeStr_2288 < 3)
         {
            throw new RoomManagerException();
         }
         var _loc11_:IRoomInstance = getRoom(param1);
         if(_loc11_ == null)
         {
            return null;
         }
         if(_SafeStr_6608 == null)
         {
            return null;
         }
         var _loc7_:RoomInstance = _loc11_ as RoomInstance;
         if(_loc7_ == null)
         {
            return null;
         }
         var _loc9_:* = null;
         var _loc14_:* = null;
         var _loc5_:* = param3;
         if(!_SafeStr_6608.hasInternalContent(param3))
         {
            var _loc10_:_SafeCls_5984 = _SafeStr_6608.getGraphicAssetCollection(param3);
            if(_loc10_ == null)
            {
               var _loc16_:Boolean = true;
               _SafeStr_6608.loadObjectContent(param3,events);
               _loc5_ = _SafeStr_6608.getPlaceHolderType(param3);
               _loc10_ = _SafeStr_6608.getGraphicAssetCollection(_loc5_);
            }
            var _loc15_:XML = _SafeStr_6608.getVisualizationXML(_loc5_);
            var _loc12_:XML = _SafeStr_6608.getLogicXML(_loc5_);
            return null;
         }
         _loc9_ = param3;
         _loc14_ = param3;
         var _loc19_:IRoomObject = _loc7_.createObjectInternal(param2,1,param3,param4);
         var _loc13_:IRoomObjectController = _loc19_ as IRoomObjectController;
         if(_loc13_ == null)
         {
            return null;
         }
         var _loc8_:IRoomObjectGraphicVisualization = _visualizationFactory.createRoomObjectVisualization(_loc9_);
         if(_loc8_ == null)
         {
            _loc11_.disposeObject(param2,param4);
            return null;
         }
         _loc8_.assetCollection = null;
         _loc8_.setExternalBaseUrls(context.configuration.getProperty("stories.image_url_base"),context.configuration.getProperty("extra_data_service_url"),context.configuration.getBoolean("extra_data_batches_enabled"));
         var _loc6_:IRoomObjectVisualizationData = null;
         _loc6_ = _visualizationFactory.getRoomObjectVisualizationData(_loc5_,_loc9_,null);
         if(!_loc8_.initialize(_loc6_))
         {
            _loc11_.disposeObject(param2,param4);
            return null;
         }
         _loc13_.setVisualization(_loc8_);
         var _loc18_:IRoomObjectEventHandler = _objectFactory.createRoomObjectLogic(_loc14_);
         _loc13_.setEventHandler(_loc18_);
         if(_loc18_ != null && null != null)
         {
            _loc18_.initialize(null);
         }
         _loc13_.setInitialized(true);
         _SafeStr_6608.roomObjectCreated(_loc13_,param1);
         return _loc13_;
      }
      
      public function createRoomObjectManager() : IRoomObjectManager
      {
         if(_objectFactory != null)
         {
            return _objectFactory.createRoomObjectManager();
         }
         return null;
      }
      
      public function isContentAvailable(param1:String) : Boolean
      {
         if(_SafeStr_6608 != null)
         {
            if(_SafeStr_6608.getGraphicAssetCollection(param1) != null)
            {
               return true;
            }
         }
         return false;
      }
      
      private function processInitialContentLoad(param1:String) : void
      {
         var _loc2_:int = 0;
         if(param1 == null)
         {
            return;
         }
         if(_SafeStr_2288 == -1)
         {
            return;
         }
         if(_SafeStr_6608 == null)
         {
            _SafeStr_2288 = -1;
            return;
         }
         if(_SafeStr_6608.getGraphicAssetCollection(param1) != null)
         {
            _loc2_ = int(_SafeStr_7498.indexOf(param1));
            if(_loc2_ >= 0)
            {
               _SafeStr_7498.splice(_loc2_,1);
            }
            if(_SafeStr_7498.length == 0)
            {
               _SafeStr_2288 = 3;
               if(_SafeStr_2200 != null)
               {
                  _SafeStr_2200.roomManagerInitialized(true);
               }
            }
         }
         else
         {
            _SafeStr_2288 = -1;
            _SafeStr_2200.roomManagerInitialized(false);
         }
      }
      
      private function onContentLoaded(param1:RoomContentLoadedEvent) : void
      {
         if(_SafeStr_6608 == null)
         {
            return;
         }
         var _loc2_:String = param1.contentType;
         if(_loc2_ == null)
         {
            if(_SafeStr_2200 != null)
            {
               _SafeStr_2200.contentLoaded(null,false);
            }
            return;
         }
         if(_SafeStr_8337.indexOf(_loc2_) < 0)
         {
            _SafeStr_8337.push(_loc2_);
         }
      }
      
      private function processLoadedContentTypes() : void
      {
         var _loc4_:String = null;
         var _loc3_:_SafeCls_5984 = null;
         var _loc1_:int = 0;
         if(_skipContentProcessingForNextFrame)
         {
            _skipContentProcessingForNextFrame = false;
            return;
         }
         var _loc2_:int = getTimer();
         while(_SafeStr_8337.length > 0)
         {
            _loc4_ = _SafeStr_8337[0];
            _SafeStr_8337.splice(0,1);
            if(!_SafeStr_6608.hasVisualizationXML(_loc4_))
            {
               if(_SafeStr_2200 != null)
               {
                  _SafeStr_2200.contentLoaded(_loc4_,false);
               }
               return;
            }
            _loc3_ = _SafeStr_6608.getGraphicAssetCollection(_loc4_);
            if(_loc3_ == null)
            {
               if(_SafeStr_2200 != null)
               {
                  _SafeStr_2200.contentLoaded(_loc4_,false);
               }
               return;
            }
            updateObjectContents(_loc4_);
            if(_SafeStr_2200 != null)
            {
               _SafeStr_2200.contentLoaded(_loc4_,true);
            }
            if(_SafeStr_7498.length > 0)
            {
               processInitialContentLoad(_loc4_);
            }
            _loc1_ = getTimer();
            if(_loc1_ - _loc2_ >= 40 && _SafeStr_10024)
            {
               _skipContentProcessingForNextFrame = true;
               break;
            }
         }
      }
      
      private function updateObjectContents(param1:String) : void
      {
         var _loc12_:XML = null;
         var _loc8_:_SafeCls_5984 = null;
         var _loc2_:IRoomObjectVisualizationData = null;
         var _loc14_:XML = null;
         var _loc17_:int = 0;
         var _loc9_:RoomInstance = null;
         var _loc11_:String = null;
         var _loc15_:Array = null;
         var _loc10_:Boolean = false;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc18_:IRoomObjectController = null;
         var _loc5_:IRoomObjectGraphicVisualization = null;
         var _loc3_:IRoomObjectEventHandler = null;
         if(param1 == null)
         {
            return;
         }
         if(_SafeStr_6608 == null || _visualizationFactory == null)
         {
            return;
         }
         var _loc6_:String = _SafeStr_6608.getVisualizationType(param1);
         var _loc13_:String = _SafeStr_6608.getLogicType(param1);
         _loc17_ = _rooms.length - 1;
         while(_loc17_ >= 0)
         {
            _loc9_ = _rooms.getWithIndex(_loc17_) as RoomInstance;
            _loc11_ = _rooms.getKey(_loc17_);
            if(_loc9_ != null)
            {
               _loc15_ = _loc9_.getObjectManagerIds();
               _loc10_ = false;
               for each(var _loc16_ in _loc15_)
               {
                  _loc4_ = _loc9_.getObjectCountForType(param1,_loc16_);
                  _loc7_ = _loc4_ - 1;
                  while(_loc7_ >= 0)
                  {
                     _loc18_ = _loc9_.getObjectWithIndexAndType(_loc7_,param1,_loc16_) as IRoomObjectController;
                     if(_loc18_ != null)
                     {
                        if(!_loc2_)
                        {
                           _loc14_ = _SafeStr_6608.getVisualizationXML(param1);
                           if(_loc14_ == null)
                           {
                              return;
                           }
                           _loc12_ = _SafeStr_6608.getLogicXML(param1);
                           _loc8_ = _SafeStr_6608.getGraphicAssetCollection(param1);
                           if(_loc8_ == null)
                           {
                              return;
                           }
                           _loc2_ = _visualizationFactory.getRoomObjectVisualizationData(param1,_loc6_,_loc14_);
                        }
                        _loc5_ = _visualizationFactory.createRoomObjectVisualization(_loc6_);
                        if(_loc5_ != null)
                        {
                           _loc5_.assetCollection = _loc8_;
                           _loc5_.setExternalBaseUrls(context.configuration.getProperty("stories.image_url_base"),context.configuration.getProperty("extra_data_service_url"),context.configuration.getBoolean("extra_data_batches_enabled"));
                           if(!_loc5_.initialize(_loc2_))
                           {
                              _loc9_.disposeObject(_loc18_.getId(),_loc16_);
                           }
                           else
                           {
                              _loc18_.setVisualization(_loc5_);
                              _loc3_ = _objectFactory.createRoomObjectLogic(_loc13_);
                              _loc18_.setEventHandler(_loc3_);
                              if(_loc3_ != null)
                              {
                                 _loc3_.initialize(_loc12_);
                              }
                              _loc18_.setInitialized(true);
                              if(_SafeStr_2200 != null)
                              {
                                 _SafeStr_2200.objectInitialized(_loc11_,_loc18_.getId(),_loc16_);
                                 _loc10_ = true;
                              }
                           }
                        }
                        else
                        {
                           _loc9_.disposeObject(_loc18_.getId(),_loc16_);
                        }
                     }
                     _loc7_--;
                  }
               }
               if(!_loc9_.hasUninitializedObjects() && _loc10_)
               {
                  _SafeStr_2200.objectsInitialized(_loc11_);
               }
            }
            _loc17_--;
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:int = 0;
         var _loc3_:RoomInstance = null;
         processLoadedContentTypes();
         _loc2_ = _rooms.length - 1;
         while(_loc2_ >= 0)
         {
            _loc3_ = _rooms.getWithIndex(_loc2_) as RoomInstance;
            if(_loc3_ != null)
            {
               _loc3_.update();
            }
            _loc2_--;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_5984 = "_-117"
 * @identifier _SafeStr_2200 = "_-E2O"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_6608 = "_-8o"
 * @identifier _SafeStr_7498 = "_-Y1K"
 * @identifier _SafeStr_7505 = "_-PN"
 * @identifier _SafeStr_8024 = "_-Yq"
 * @identifier _SafeStr_8234 = "_-C1P"
 * @identifier _SafeStr_8337 = "_-t1v"
 * @identifier _SafeStr_10024 = "_-523"
 */
