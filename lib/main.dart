import 'package:flutter/cupertino.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      title: 'Navegación Demo',
      theme: CupertinoThemeData(
        brightness: Brightness.light,
        primaryColor: CupertinoColors.activeBlue,
        textTheme: CupertinoTextThemeData(
          textStyle: TextStyle(
            fontFamily: '.SF Pro Text',
            color: CupertinoColors.label,
          ),
        ),
      ),
      home: LoginScreen(),
    );
  }
}

// ──────────────────────────────────────────────
// PANTALLA 1: LOGIN
// ──────────────────────────────────────────────
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 60),

              // ── App icon ──
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: CupertinoColors.activeBlue,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: CupertinoColors.activeBlue.withOpacity(0.35),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(
                  CupertinoIcons.person_2_fill,
                  color: CupertinoColors.white,
                  size: 46,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Bienvenido',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: CupertinoColors.label,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Inicia sesión para continuar',
                style: TextStyle(
                  fontSize: 15,
                  color: CupertinoColors.secondaryLabel,
                ),
              ),

              const SizedBox(height: 36),

              // ── Campos agrupados estilo iOS Settings ──
              CupertinoListSection.insetGrouped(
                children: [
                  CupertinoTextFormFieldRow(
                    controller: _emailController,
                    prefix: const Text('Email'),
                    placeholder: 'nombre@ejemplo.com',
                    keyboardType: TextInputType.emailAddress,
                    autocorrect: false,
                  ),
                  CupertinoTextFormFieldRow(
                    controller: _passwordController,
                    prefix: const Text('Contraseña'),
                    placeholder: 'Requerida',
                    obscureText: true,
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // ── Botón Iniciar sesión ──
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  width: double.infinity,
                  child: CupertinoButton.filled(
                    borderRadius: BorderRadius.circular(12),
                    onPressed: () {
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                            builder: (_) => const MenuScreen()),
                      );
                    },
                    child: const Text(
                      'Iniciar sesión',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              CupertinoButton(
                onPressed: () {},
                child: const Text(
                  '¿Olvidaste tu contraseña?',
                  style: TextStyle(fontSize: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}

// ──────────────────────────────────────────────
// PANTALLA 2: MENÚ PRINCIPAL
// ──────────────────────────────────────────────
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Inicio'),
        backgroundColor: CupertinoColors.systemBackground,
        border: Border(
          bottom: BorderSide(color: CupertinoColors.separator, width: 0.5),
        ),
      ),
      child: SafeArea(
        child: ListView(
          children: [
            const SizedBox(height: 28),

            // ── Encabezado de usuario ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: CupertinoColors.activeBlue,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      CupertinoIcons.person_fill,
                      color: CupertinoColors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mi Cuenta',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: CupertinoColors.label,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'usuario@ejemplo.com',
                        style: TextStyle(
                          fontSize: 13,
                          color: CupertinoColors.secondaryLabel,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(
                    CupertinoIcons.chevron_forward,
                    color: CupertinoColors.tertiaryLabel,
                    size: 18,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // ── Sección principal ──
            CupertinoListSection.insetGrouped(
              header: const Text('OPCIONES'),
              children: [
                CupertinoListTile(
                  leading: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: CupertinoColors.activeGreen,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: const Icon(
                      CupertinoIcons.person_add_solid,
                      color: CupertinoColors.white,
                      size: 17,
                    ),
                  ),
                  title: const Text('Registrar Personas'),
                  trailing: const CupertinoListTileChevron(),
                  onTap: () {
                    Navigator.push(
                      context,
                      CupertinoPageRoute(
                          builder: (_) => const RegistroPersonasScreen()),
                    );
                  },
                ),
              ],
            ),

            // ── Sección cerrar sesión ──
            CupertinoListSection.insetGrouped(
              children: [
                CupertinoListTile(
                  leading: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: CupertinoColors.destructiveRed,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: const Icon(
                      CupertinoIcons.square_arrow_left,
                      color: CupertinoColors.white,
                      size: 17,
                    ),
                  ),
                  title: const Text(
                    'Cerrar sesión',
                    style: TextStyle(color: CupertinoColors.destructiveRed),
                  ),
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      CupertinoPageRoute(builder: (_) => const LoginScreen()),
                      (route) => false,
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────
// MODELO
// ──────────────────────────────────────────────
class Persona {
  final String nombre;
  final String email;
  final int edad;
  final String telefono;
  final String ciudad;

  Persona({
    required this.nombre,
    required this.email,
    required this.edad,
    required this.telefono,
    required this.ciudad,
  });
}

// ──────────────────────────────────────────────
// PANTALLA 3: REGISTRO DE PERSONAS
// ──────────────────────────────────────────────
class RegistroPersonasScreen extends StatefulWidget {
  const RegistroPersonasScreen({super.key});

  @override
  State<RegistroPersonasScreen> createState() => _RegistroPersonasScreenState();
}

class _RegistroPersonasScreenState extends State<RegistroPersonasScreen> {
  final _nombreController = TextEditingController();
  final _emailController = TextEditingController();
  final _edadController = TextEditingController();
  final _telefonoController = TextEditingController();
  final _ciudadController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Nuevo Registro'),
        backgroundColor: CupertinoColors.systemBackground,
        border: Border(
          bottom: BorderSide(color: CupertinoColors.separator, width: 0.5),
        ),
      ),
      child: SafeArea(
        child: ListView(
          children: [
            const SizedBox(height: 20),

            // ── Sección datos personales ──
            CupertinoListSection.insetGrouped(
              header: const Text('DATOS PERSONALES'),
              children: [
                CupertinoTextFormFieldRow(
                  controller: _nombreController,
                  prefix: const _FieldLabel('Nombre'),
                  placeholder: 'Nombre completo',
                  textCapitalization: TextCapitalization.words,
                ),
                CupertinoTextFormFieldRow(
                  controller: _edadController,
                  prefix: const _FieldLabel('Edad'),
                  placeholder: 'Años',
                  keyboardType: TextInputType.number,
                ),
              ],
            ),

            // ── Sección contacto ──
            CupertinoListSection.insetGrouped(
              header: const Text('CONTACTO'),
              children: [
                CupertinoTextFormFieldRow(
                  controller: _emailController,
                  prefix: const _FieldLabel('Email'),
                  placeholder: 'nombre@ejemplo.com',
                  keyboardType: TextInputType.emailAddress,
                  autocorrect: false,
                ),
                CupertinoTextFormFieldRow(
                  controller: _telefonoController,
                  prefix: const _FieldLabel('Teléfono'),
                  placeholder: '+51 999 999 999',
                  keyboardType: TextInputType.phone,
                ),
                CupertinoTextFormFieldRow(
                  controller: _ciudadController,
                  prefix: const _FieldLabel('Ciudad'),
                  placeholder: 'Lima',
                ),
              ],
            ),

            const SizedBox(height: 8),

            // ── Botón guardar ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: CupertinoButton.filled(
                  borderRadius: BorderRadius.circular(12),
                  onPressed: () {
                    Navigator.push(
                      context,
                      CupertinoPageRoute(
                          builder: (_) => const ListaPersonasScreen()),
                    );
                  },
                  child: const Text(
                    'Guardar y ver lista',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 17),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _emailController.dispose();
    _edadController.dispose();
    _telefonoController.dispose();
    _ciudadController.dispose();
    super.dispose();
  }
}

// Helper: label de campo con ancho fijo (alineación estilo Settings)
class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      child: Text(
        text,
        style: const TextStyle(
          color: CupertinoColors.label,
          fontSize: 16,
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────
// PANTALLA 4: LISTA DE PERSONAS
// ──────────────────────────────────────────────
class ListaPersonasScreen extends StatelessWidget {
  const ListaPersonasScreen({super.key});

  List<Persona> _generarPersonas() {
    final nombres = [
      'Azañero Vidal', 'Carlos López', 'María Rodríguez',
      'Juan Pérez', 'Laura Martínez',
    ];
    final emails = [
      'vhap@email.com', 'carlos@email.com', 'maria@email.com',
      'juan@email.com', 'laura@email.com',
    ];
    final edades = [21, 32, 28, 35, 41];
    final telefonos = [
      '968 472 753', '555-0102', '555-0103', '555-0104', '555-0105',
    ];
    final ciudades = ['Lima', 'Barcelona', 'Valencia', 'Sevilla', 'Bilbao'];

    final avatarColors = [
      CupertinoColors.activeBlue,
      CupertinoColors.activeGreen,
      CupertinoColors.systemOrange,
      CupertinoColors.systemPurple,
      CupertinoColors.destructiveRed,
    ];

    return List.generate(
      5,
      (i) => _PersonaConColor(
        nombre: nombres[i],
        email: emails[i],
        edad: edades[i],
        telefono: telefonos[i],
        ciudad: ciudades[i],
        color: avatarColors[i],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final personas = _generarPersonas();

    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Personas'),
        backgroundColor: CupertinoColors.systemBackground,
        border: Border(
          bottom: BorderSide(color: CupertinoColors.separator, width: 0.5),
        ),
      ),
      child: SafeArea(
        child: ListView(
          children: [
            const SizedBox(height: 10),
            CupertinoListSection.insetGrouped(
              header: Text('${personas.length} CONTACTOS'),
              children: personas.map((persona) {
                final p = persona as _PersonaConColor;
                return CupertinoListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: p.color,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        p.nombre[0].toUpperCase(),
                        style: const TextStyle(
                          color: CupertinoColors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 17,
                        ),
                      ),
                    ),
                  ),
                  title: Text(
                    p.nombre,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    p.ciudad,
                    style: const TextStyle(
                      color: CupertinoColors.secondaryLabel,
                      fontSize: 13,
                    ),
                  ),
                  trailing: const CupertinoListTileChevron(),
                  onTap: () {
                    Navigator.push(
                      context,
                      CupertinoPageRoute(
                          builder: (_) => PerfilScreen(persona: p)),
                    );
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

// Persona con color de avatar
class _PersonaConColor extends Persona {
  final Color color;

  _PersonaConColor({
    required super.nombre,
    required super.email,
    required super.edad,
    required super.telefono,
    required super.ciudad,
    required this.color,
  });
}

// ──────────────────────────────────────────────
// PANTALLA 5: PERFIL
// ──────────────────────────────────────────────
class PerfilScreen extends StatelessWidget {
  final Persona persona;

  const PerfilScreen({super.key, required this.persona});

  @override
  Widget build(BuildContext context) {
    final avatarColor = persona is _PersonaConColor
        ? (persona as _PersonaConColor).color
        : CupertinoColors.activeBlue;

    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: CupertinoNavigationBar(
        middle: Text(persona.nombre.split(' ').first),
        backgroundColor: CupertinoColors.systemBackground,
        border: const Border(
          bottom: BorderSide(color: CupertinoColors.separator, width: 0.5),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {},
          child: const Text('Editar'),
        ),
      ),
      child: SafeArea(
        child: ListView(
          children: [
            const SizedBox(height: 28),

            // ── Avatar + nombre ──
            Column(
              children: [
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    color: avatarColor,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      persona.nombre[0].toUpperCase(),
                      style: const TextStyle(
                        color: CupertinoColors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  persona.nombre,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: CupertinoColors.label,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  persona.ciudad,
                  style: const TextStyle(
                    fontSize: 15,
                    color: CupertinoColors.secondaryLabel,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            // ── Acciones rápidas (estilo Contactos de iOS) ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _ActionButton(
                    icon: CupertinoIcons.phone_fill,
                    label: 'Llamar',
                    color: CupertinoColors.activeGreen,
                  ),
                  const SizedBox(width: 12),
                  _ActionButton(
                    icon: CupertinoIcons.mail_solid,
                    label: 'Email',
                    color: CupertinoColors.activeBlue,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ── Info de contacto ──
            CupertinoListSection.insetGrouped(
              header: const Text('INFORMACIÓN DE CONTACTO'),
              children: [
                _InfoRow(
                  label: 'Teléfono',
                  value: persona.telefono,
                  valueColor: CupertinoColors.activeBlue,
                ),
                _InfoRow(
                  label: 'Email',
                  value: persona.email,
                  valueColor: CupertinoColors.activeBlue,
                ),
              ],
            ),

            // ── Info personal ──
            CupertinoListSection.insetGrouped(
              header: const Text('INFORMACIÓN PERSONAL'),
              children: [
                _InfoRow(label: 'Edad', value: '${persona.edad} años'),
                _InfoRow(label: 'Ciudad', value: persona.ciudad),
              ],
            ),

            // ── Cerrar sesión ──
            CupertinoListSection.insetGrouped(
              children: [
                CupertinoListTile(
                  title: const Text(
                    'Cerrar sesión',
                    style: TextStyle(
                      color: CupertinoColors.destructiveRed,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      CupertinoPageRoute(builder: (_) => const LoginScreen()),
                      (route) => false,
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ── Botón de acción rápida (estilo app Contactos) ──
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: () {},
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: CupertinoColors.secondarySystemGroupedBackground,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 22),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Fila de información ──
class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const _InfoRow({
    required this.label,
    required this.value,
    this.valueColor = CupertinoColors.label,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoListTile(
      title: Text(
        label,
        style: const TextStyle(
          color: CupertinoColors.secondaryLabel,
          fontSize: 15,
        ),
      ),
      trailing: Text(
        value,
        style: TextStyle(
          color: valueColor,
          fontSize: 15,
        ),
      ),
    );
  }
}