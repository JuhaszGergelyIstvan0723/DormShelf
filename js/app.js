;(function(window, angular) {

// Lazy load files
  const lazyLoad = (files) => {
    if (!Array.isArray(files)) files = [files];
    const paths = files.map(file => file.includes('/') ? 
                            file : `./js/controllers/${file}`);
    return ['$ocLazyLoad', ($ocLazyLoad) => $ocLazyLoad.load(paths)];
  };
  const lazyLoadForCss = (files) => {
    if (!Array.isArray(files)) files = [files];
    const paths = files.map(file => file.includes('/') ? 
                            file : `./css/${file}`);
    return ['$ocLazyLoad', ($ocLazyLoad) => $ocLazyLoad.load(paths)];
  };

  'use strict';
angular.module("myApp",[
  'ui.router',
  'oc.lazyLoad'
])
.filter("",[])
.config([
    '$stateProvider', 
    '$urlRouterProvider', 
    function($stateProvider, $urlRouterProvider) {

      $stateProvider
      .state('root', {
        views: {
          '': {
            templateUrl: './html/components/root.html'
          },
          'header@root': {
            templateUrl: './html/components/header.html',
            controller: 'headerController'
          },
          'footer@root': {
            templateUrl: './html/components/footer.html',
            controller: 'footerController'
          }
        }
      })
			.state('home', {
				url: '/',
        parent: 'root',
				templateUrl: './html/pages/home.html',
				controller: 'homeController',
        resolve: { loadRootDeps: lazyLoad('home.controller.js')}
			})
			.state('konyvek', {
				url: '/konyvek',
        parent: 'root',
				templateUrl: './html/pages/books.html',
				controller: 'booksController',
        resolve: { loadRootDeps: lazyLoad('books.controller.js'), loadCss: lazyLoadForCss('books.css') }
			})
			.state('bejelentkezes', {
				url: '/bejelentkezes',
        parent: 'root',
				templateUrl: './html/pages/login.html',
				controller: 'loginController',
        resolve: { loadRootDeps: lazyLoad('login.controller.js') }
			})
      .state('regisztracio', {
				url: '/regisztracio',
        parent: 'root',
				templateUrl: './html/pages/registration.html',
				controller: 'registrationController',
        resolve: { loadRootDeps: lazyLoad('registration.controller.js') }
			})
      .state('rolunk', {
				url: '/rolunk',
        parent: 'root',
				templateUrl: './html/pages/aboutus.html',
				controller: 'aboutusController',
        resolve: { loadRootDeps: lazyLoad('aboutus.controller.js') }
			})

      $urlRouterProvider.otherwise('/');
    }
  ])

  // Application run
  .run([
    '$rootScope',
    '$http',
    'auth',
    function($rootScope, $http, auth) {
			console.log('Run...');
      if(localStorage.getItem("remMe")=="true"){
        $http.get("./php/me.php")
        .then(r=>{
          if(!r.data.error){
            auth.set(r.data.data)
          }else
            console.error(r.data.data);
        })
        .catch(e=>console.error(e));
      }
    }
  ])



.controller("appController",[
  '$scope',
  function($scope){
  }
])

.controller("headerController",[
  '$scope',
  'auth',
  function($scope, auth){
    $scope.auth=auth;
  }
])

.controller("footerController",[
    '$scope',
    function($scope){
      $scope.date=new Date().getFullYear();
    }
])


.directive('profil', [
    () => {
			return {
				restrict: 'EA',
				scope: {userData:'='},
				templateUrl:"./html/directives/profilModal.html"
      };
      
		}
	])

  // Authorisation
  .factory('auth', [
    function() {
      let user = null;
      const obj = {

        // Set user
        set: (data) => {
          if (Object.hasOwn(data, 'id') &&
              !isNaN(data.id) &&
              data.id > 0 &&
              Object.hasOwn(data, 'type') &&
              typeof data.type === 'string') {
            user = structuredClone(data);
            return true;
          } 
          user = null;
          return false;
        },

        // Get user
        me: () => user,

        // Check user logged
        isLoggedIn: () => user !== null,

        // Get user one property
        getProp: (key) => {
          if (!obj.isLoggedIn() ||
              !Object.hasOwn(user, key)) return null;
          return user[key];
        },

        // Check user is administrator
        isAdmin: () => obj.hasType('A'),

        // Check user has type
        hasType: (type) => obj.getProp('type') === type,

        // Logout
        logout: () => user = null
      }

      return obj;
    }
  ])
  
})(window, angular);