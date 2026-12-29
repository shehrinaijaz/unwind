import 'package:flutter/material.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import '../view_models/session_view_model.dart';
import 'relax_ready_screen.dart';

class AtmosphereScreen extends StatefulWidget {
  const AtmosphereScreen({super.key});
  @override
  State<AtmosphereScreen> createState() => _AtmosphereScreenState();
}

class _AtmosphereScreenState extends State<AtmosphereScreen> {
  static const _icons = [Icons.water_drop_outlined, Icons.waves, Icons.forest_outlined, Icons.nightlight_outlined];
  Atmosphere _picked = session.atmosphere;

  Widget _card(Atmosphere a) => GestureDetector(
        onTap: () => setState(() => _picked = a),
        child: Container(
          decoration: BoxDecoration(
            color: a == _picked ? const Color(0xFFDDD2F7) : AppColors.glass,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: a == _picked ? AppColors.selectedBorder : AppColors.glassBorder, width: 2),
          ),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(_icons[a.index], size: 48, color: AppColors.deepPurple),
            const SizedBox(height: 8),
            Text(a.title, style: AppText.heading(26)),
            Text(a.caption, style: AppText.body(12)),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Stack(children: [
          GradientBg(
            colors: const [Color(0xFFD3CCF6), Color(0xFFE6E2FB), Color(0xFFFBE9EA)],
            child: SafeArea(
              child: ListView(padding: const EdgeInsets.all(24), children: [
                const LotusLogo(lotusSize: 36, textSize: 18),
                const SizedBox(height: 20),
                Text('Pick your\natmosphere', textAlign: TextAlign.center, style: AppText.heading(40)),
                const SizedBox(height: 24),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  children: [for (final a in Atmosphere.values) _card(a)],
                ),
                const SizedBox(height: 24),
                Center(
                  child: PrimaryButton(
                    label: 'Continue',
                    onPressed: () {
                      session.chooseAtmosphere(_picked);
                      Navigator.of(context).push(fadeRoute(const RelaxReadyScreen()));
                    },
                  ),
                ),
              ]),
            ),
          ),
          const BackCircle(),
        ]),
      );
}
