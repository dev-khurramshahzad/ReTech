using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ReTech.Models;
using System.Diagnostics;
using System.Security.Cryptography.Xml;
using System.Text;

namespace ReTech.Controllers
{
    public class HomeController : Controller
    {
        public static List<CartItem> CartData = new List<CartItem>();

        private readonly ILogger<HomeController> _logger;
        private DbShoppingStoreContext db;

        public static Customer LoggedInUser = null;

        public HomeController(ILogger<HomeController> logger, DbShoppingStoreContext context)
        {
            _logger = logger;
            db = context;
        }

        public IActionResult Index()
        {
            return View();
        }

        public IActionResult Categories()
        {
            var categories = db.Categories.ToList();
            return View(categories);
        }



        public IActionResult Brands()
        {
            var brands = db.Brands.ToList();
            return View(brands);
        }



        public IActionResult Products(int? id, int? brand)
        {
            // Displaying Brands and Categories List on Side
            ViewBag.Cats = db.Categories.ToList();
            ViewBag.Brands = db.Brands.ToList();

            //Filter Category
            var products = db.Products.Include(x => x.CategoryF).Include(x => x.BrandF).ToList();
            if (id != null)
            {
                return View(products.Where(x => x.CategoryFid == id));
            }

            //Filter Brand
            if (brand != null)
            {
                return View(products.Where(x => x.BrandFid == brand));
            }

            return View(products);
        }

        public IActionResult ProductDetails(int id)
        {
            var product = db.Products.Include(x => x.BrandF).Include(x => x.CategoryF).FirstOrDefault(x => x.ProductId == id);
            return View(product);
        }

        public IActionResult Cart()
        {
            return View(CartData);
        }

        public IActionResult AddToCart(int id)
        {
            var p = db.Products.Include(x => x.BrandF).Include(x => x.CategoryF).FirstOrDefault(x => x.ProductId == id);
            if (checkForExistingItem(id) == -1)
            {
                CartData.Add(new CartItem { product = p, quantity = 1 });
            }
            else
            {
                CartData[checkForExistingItem(id)].quantity++;
            }


            return RedirectToAction("Cart");
        }

        public IActionResult Remove(int id)
        {

            CartData.RemoveAt(checkForExistingItem(id));

            return RedirectToAction("Cart");
        }



        int checkForExistingItem(int id)
        {
            int FoundIndex = -1;
            for (int i = 0; i < CartData.Count; i++)
            {
                if (id == CartData[i].product.ProductId)
                {
                    FoundIndex = i;
                }
            }
            return FoundIndex;
        }

        public IActionResult Checkout()
        {
            return View(CartData);
        }


        public IActionResult PlaceOrder(string total)
        {

            if (CartData.Count < 1)
            {
                TempData["Title"] = "Message";
                TempData["Message"] = "Your cart is empty.";
                TempData["Icon"] = "error";
                return Redirect("/Home/Cart");
            }

            if (LoggedInUser == null)
            {
                TempData["Title"] = "Message";
                TempData["Message"] = "You Must login to confirm order";
                TempData["Icon"] = "error";
                return Redirect("/Home/Login");
            }
            Order order = new Order
            {
                CustomerFid = LoggedInUser.CustomerId,
                OrderDate = DateTime.Now,
                TotalAmount = decimal.Parse(total),
            };

            db.Add(order);
            db.SaveChanges();

            foreach (var item in CartData)
            {
                OrderDetail orderDetail = new OrderDetail
                {
                    OrderFid = order.OrderId,
                    Quantity = item.quantity,
                    ProductFid = item.product.ProductId,
                    UnitPrice = item.product.Price
                   
                };

                db.Add(orderDetail);
                db.SaveChanges();
            }


            TempData["Title"] = "Login";
            TempData["Message"] = "Order Placed.";
            TempData["Icon"] = "success";


            return Redirect("/Home/OrderConfirmed/" + order.OrderId);
        }


		public IActionResult OrderConfirmed(int id)
		{
            var order = db.Orders.Include(x=>x.CustomerF).Include(x => x.OrderDetails).ThenInclude(x=>x.ProductF).FirstOrDefault(x => x.OrderId == id);
			return View(order);
		}




		public IActionResult AdminIndex()
        {
            return View();
        }

        public IActionResult Privacy()
        {
            return View();
        }

        public IActionResult Contact()
        {
            return View();
        }

        public IActionResult Login()
        {
            return View();
        }

        public IActionResult LoginCheck(string txtEmail, string txtPass)
        {

            Customer customer = db.Customers.Where(x => x.Email == txtEmail && x.Password == txtPass).FirstOrDefault();
            if (customer == null)
            {
                TempData["Title"] = "Error";
                TempData["Message"] = "Email or password incorrect";
                TempData["Icon"] = "error";

                return Redirect("/Home/Login");
            }
            else
            {
                LoggedInUser = customer;
                TempData["Title"] = "Login";
                TempData["Message"] = "Logged In successfully.";
                TempData["Icon"] = "success";

                return Redirect("/Home/Index");

            }


        }

        public IActionResult Register(string txtName, string txtEmail, string txtPass, string txtCPass)
        {

            if (txtPass != txtCPass)
            {
                TempData["Title"] = "Error";
                TempData["Message"] = "Passwords do not match.";
                TempData["Icon"] = "warning";

                return Redirect("/Home/Login");
            }

            Customer cust = db.Customers.Where(x => x.Email.Equals(txtEmail)).FirstOrDefault();
            if (cust != null)
            {
                TempData["Title"] = "Already Exists";
                TempData["Message"] = "This Email is already registered";
                TempData["Icon"] = "warning";

                return Redirect("/Home/Login");
            }

            Customer customer = new Customer()
            {
                FullName = txtName,
                Email = txtEmail,
                Password = txtPass,
            };

            db.Add(customer);
            db.SaveChanges();

            TempData["Title"] = "Account Registered";
            TempData["Message"] = "Account has been created successfully.";
            TempData["Icon"] = "success";

            return Redirect("/Home/Login");
        }






    }
}
