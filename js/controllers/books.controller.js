;(function(window, angular) {
  angular.module("myApp",[]).controller("booksController",[
    '$scope',
    '$http',
    function($scope, $http){
      console.log("Books controller run..");
      $scope.books;
      $scope.filters={
        tipus:null,
        mufaj:null,
        search:"",
        elerheto:true
      }
      

      $scope.filtersCancel=()=>{
        $scope.filters={
        tipus:null,
        mufaj:null,
        search:"",
        elerheto:true
        }
      }
      $scope.getBooks=()=>{
        $http.post("./php/getBooks.php")
        .then(function(r){
          if(r.data.data){
            $scope.books=r.data.data;
            $scope.$applyAsync();
          }else{
            $scope.status=r.data.error;
          }
        })
      };
      $scope.getTypes=()=>{
        $http.post("./php/getTypes.php")
        .then(function(r){
          if(r.data.data){
            $scope.types=r.data.data;
          }
        })
      }
      $scope.getTypes();
      $scope.getBooks();

      $scope.getGenre= function(){
        $http.post("./php/getGenre.php", {id:$scope.filters.tipus.id})
        .then(function(r){
          if(r.data.data){
            $scope.genre=r.data.data
          }
        })
      }

    }
  ])
})(window, angular);