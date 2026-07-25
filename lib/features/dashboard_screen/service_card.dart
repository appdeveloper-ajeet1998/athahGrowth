import 'package:flutter/material.dart';
import 'appColors.dart';
import 'service_model.dart';

class ServiceCard extends StatefulWidget {
  final ServiceModel service;
  final VoidCallback onTap;

  const ServiceCard({
    super.key,
    required this.service,
    required this.onTap,
  });

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  bool isPressed = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 150,
      ),
      lowerBound: .95,
      upperBound: 1,
      value: 1,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    setState(() {
      isPressed = true;
    });
    _controller.reverse();
  }

  void _onTapUp(TapUpDetails details) {
    setState(() {
      isPressed = false;
    });
    _controller.forward();
    widget.onTap();
  }

  void _onTapCancel() {
    setState(() {
      isPressed = false;
    });
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _controller,
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        child: AnimatedContainer(
          duration: const Duration(
            milliseconds: 250,
          ),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius:
            BorderRadius.circular(24),
            border: Border.all(
              color: isPressed
                  ? AppColors.primaryGold
                  : AppColors.primaryGold
                  .withOpacity(.18),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: isPressed
                    ? AppColors.primaryGold
                    .withOpacity(.20)
                    : Colors.black
                    .withOpacity(.25),
                blurRadius: isPressed ? 25 : 12,
                spreadRadius: isPressed ? 1 : 0,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Container(
                  height: 52,
                  width: 52,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.service.color
                        .withOpacity(.15),
                  ),
                  child: Icon(
                    widget.service.icon,
                    color: widget.service.color,
                    size: 28,
                  ),
                ),

                const Spacer(),

                Text(
                  widget.service.title,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontWeight:
                    FontWeight.w700,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  widget.service.subtitle,
                  style: const TextStyle(
                    color:
                    AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Text(
                      "Explore",
                      style: TextStyle(
                        color:
                        AppColors.primaryGold,
                        fontWeight:
                        FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),

                    const SizedBox(width: 4),

                    const Icon(
                      Icons.arrow_forward_ios,
                      size: 12,
                      color:
                      AppColors.primaryGold,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}