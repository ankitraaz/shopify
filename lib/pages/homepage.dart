import 'package:flutter/material.dart';
import 'package:shopify/pages/products/product_page.dart';
import 'package:shopify/widgets/app_drawer.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  bool showTrialDetails = false;
  final TextEditingController _storeThemeController = TextEditingController(
    text: "Modern handmade jewelry",
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        backgroundColor: theme.colorScheme.primary,
        iconTheme: IconThemeData(color: theme.colorScheme.onPrimary),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/shopify.png', height: 28),
            const SizedBox(width: 10),
            Text(
              'Shopify',
              style: TextStyle(color: theme.colorScheme.onPrimary),
            ),
          ],
        ),
      ),
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      theme.colorScheme.primary.withOpacity(0.8),
                      theme.colorScheme.primary,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Select a plan to get 3 months for ₹20/month",
                        style: TextStyle(
                          color: theme.colorScheme.onPrimary,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.onPrimary,
                        foregroundColor: theme.colorScheme.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text("Select a plan"),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              taskCard(
                title: "Add your first product",
                description:
                    "Start by adding a product and a few key details. Not ready?",
                actionText: "Add product",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProductPage(),
                    ),
                  );
                },
                linkText: "Start with a sample product",
              ),
              taskCard(
                title: "Design your store",
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Describe your business to generate custom themes or ",
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        "browse pre-designed themes",
                        style: TextStyle(color: theme.colorScheme.primary),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _storeThemeController,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.auto_fix_high),
                      label: const Text("Generate"),
                    ),
                  ],
                ),
              ),
              taskCard(
                title: "Add payment methods",
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.payment, color: Colors.indigo),
                        SizedBox(width: 8),
                        Text("PayPal"),
                        SizedBox(width: 10),
                        Text("VISA"),
                        SizedBox(width: 10),
                        Text("Mastercard"),
                        SizedBox(width: 10),
                        Text("and more"),
                      ],
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton(
                      onPressed: () {},
                      child: const Text("Activate"),
                    ),
                  ],
                ),
              ),
              taskCard(
                title: "Review your shipping rates",
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      children: const [
                        Chip(label: Text("🇮🇳 Domestic")),
                        Chip(label: Text("and more")),
                      ],
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton(
                      onPressed: () {},
                      child: const Text("Review"),
                    ),
                  ],
                ),
              ),
              taskCard(
                title: "Customize your domain",
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Expanded(child: Text("hthjz9-nq.myshopify.com")),
                        IconButton(
                          icon: const Icon(Icons.copy),
                          onPressed: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton(
                      onPressed: () {},
                      child: const Text("Customize"),
                    ),
                  ],
                ),
              ),
              taskCard(
                title: "Take your store from first day to first sale",
                description:
                    "Learn how to build an online business with Shopify’s ecommerce platform. Get all the knowledge you need to share your product with the world.",
                actionText: "View course",
                onPressed: () {},
              ),
              taskCard(
                title: "Free tools to help you grow",
                description:
                    "Resize images, calculate your profit margin, create shipping labels or generate an invoice instantly with our business tools. For free.",
                onPressed: () {},
                showDismiss: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    OutlinedButton(
                      onPressed: () {},
                      child: const Text("ChatGPT"),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton(
                      onPressed: () {},
                      child: const Text("Gemini"),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.bottomCenter,
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          showTrialDetails = !showTrialDetails;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 20,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Less than a day left in your trial",
                              style: TextStyle(
                                color: theme.colorScheme.onPrimary,
                              ),
                            ),
                            Icon(
                              showTrialDetails
                                  ? Icons.expand_more
                                  : Icons.expand_less,
                              color: theme.colorScheme.onPrimary,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (showTrialDetails)
                      Container(
                        margin: const EdgeInsets.only(top: 8),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Your trial ends on July 12",
                              style: TextStyle(
                                color: theme.colorScheme.onPrimary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Select a plan and get:",
                              style: TextStyle(
                                color: theme.colorScheme.onPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "• First 3 months for ₹20/month\n• \$20 USD Domain discount",
                              style: TextStyle(
                                color: theme.colorScheme.onPrimary,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: theme.colorScheme.onPrimary,
                                foregroundColor: theme.colorScheme.primary,
                              ),
                              child: const Text("Select a plan"),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget taskCard({
    required String title,
    String? description,
    String? actionText,
    VoidCallback? onPressed,
    Widget? child,
    String? linkText,
    bool showDismiss = false,
  }) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showDismiss)
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () {},
              ),
            ),
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: theme.textTheme.bodyLarge?.color,
            ),
          ),
          if (description != null) ...[
            const SizedBox(height: 6),
            Text(description, style: theme.textTheme.bodyMedium),
          ],
          if (linkText != null)
            GestureDetector(
              onTap: () {},
              child: Text(
                linkText,
                style: TextStyle(color: theme.colorScheme.primary),
              ),
            ),
          if (child != null) ...[const SizedBox(height: 12), child],
          if (actionText != null && onPressed != null) ...[
            const SizedBox(height: 12),
            OutlinedButton(onPressed: onPressed, child: Text(actionText)),
          ],
        ],
      ),
    );
  }
}
