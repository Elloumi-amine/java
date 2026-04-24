import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'validation_page_admin_model.dart';
export 'validation_page_admin_model.dart';

/// LearnHub Admin — Validate internship applications.
/// Tab 1: Pending applications (statut == 'en_attente') from Firestore.
/// Tab 2: All internship offers.
/// Tab 3: Academic resources.
/// Accept/Reject buttons update the application statut field.
class ValidationPageAdminWidget extends StatefulWidget {
  const ValidationPageAdminWidget({super.key});

  static String routeName = 'validationPageAdmin';
  static String routePath = '/validationPageAdmin';

  @override
  State<ValidationPageAdminWidget> createState() =>
      _ValidationPageAdminWidgetState();
}

class _ValidationPageAdminWidgetState extends State<ValidationPageAdminWidget>
    with SingleTickerProviderStateMixin {
  late ValidationPageAdminModel _model;
  late TabController _tabController;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ValidationPageAdminModel());
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();
    _tabController.dispose();
    super.dispose();
  }

  // ── Helpers ──────────────────────────────────────────────────────────────

  /// Shows a dialog to enter a rejection reason, then updates the document.
  Future<void> _refuserCandidature(DocumentReference appRef) async {
    final reasonController = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Motif de refus',
            style: FlutterFlowTheme.of(context).titleMedium),
        content: TextField(
          controller: reasonController,
          decoration: InputDecoration(
            hintText: 'Expliquez le motif du refus...',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
          maxLines: 3,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text('Annuler',
                style: TextStyle(color: FlutterFlowTheme.of(context).secondaryText)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFEF4444)),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text('Refuser', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await appRef.update({
        'statut': 'refuse',
        'commentaire': reasonController.text.trim(),
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Candidature refusée.'),
          backgroundColor: Color(0xFFEF4444),
        ));
      }
    }
    reasonController.dispose();
  }

  /// Accepts a candidature: updates statut to 'accepte'.
  Future<void> _validerCandidature(DocumentReference appRef) async {
    await appRef.update({'statut': 'accepte', 'commentaire': 'Candidature acceptée.'});
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Candidature validée avec succès !'),
        backgroundColor: Color(0xFF10B981),
      ));
    }
  }

  // ── Shared card builder ───────────────────────────────────────────────────

  Widget _buildApplicationCard(ApplicationsRecord app) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 8,
              color: Color(0x1A000000),
              offset: Offset(0, 2),
            )
          ],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFFFF6B35), Color(0xFF4F46E5)],
                        stops: [0, 1],
                        begin: AlignmentDirectional(1, 1),
                        end: AlignmentDirectional(-1, -1),
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Align(
                      child: Icon(Icons.person_rounded,
                          color: Colors.white, size: 24),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          app.nomEtudiant.isNotEmpty
                              ? app.nomEtudiant
                              : 'Candidat inconnu',
                          style: FlutterFlowTheme.of(context)
                              .titleMedium
                              .override(
                                font: GoogleFonts.interTight(
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle),
                                color: Color(0xFF111827),
                                fontSize: 15,
                                letterSpacing: 0,
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .fontStyle,
                              ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'ID: ${app.userId}',
                          style: FlutterFlowTheme.of(context).bodySmall.override(
                                font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .fontStyle),
                                color: Color(0xFF6B7280),
                                fontSize: 12,
                                letterSpacing: 0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .fontStyle,
                              ),
                        ),
                        if (app.date != null) ...[
                          SizedBox(height: 2),
                          Text(
                            dateTimeFormat('relative', app.date),
                            style: FlutterFlowTheme.of(context)
                                .bodySmall
                                .override(
                                  font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontStyle),
                                  color: Color(0xFF9CA3AF),
                                  fontSize: 11,
                                  letterSpacing: 0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodySmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodySmall
                                      .fontStyle,
                                ),
                          ),
                        ],
                        if (app.lettre.isNotEmpty) ...[
                          SizedBox(height: 4),
                          Text(
                            app.lettre,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: FlutterFlowTheme.of(context)
                                .bodySmall
                                .override(
                                  font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontStyle),
                                  color: Color(0xFF6B7280),
                                  fontSize: 12,
                                  letterSpacing: 0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodySmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodySmall
                                      .fontStyle,
                                ),
                          ),
                        ],
                        if (app.cvUrl.isNotEmpty) ...[
                          SizedBox(height: 6),
                          Container(
                            padding:
                                EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Color(0xFFEEF2FF),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.attach_file_rounded,
                                    color: Color(0xFF4F46E5), size: 14),
                                SizedBox(width: 4),
                                Text('CV joint',
                                    style: TextStyle(
                                        color: Color(0xFF4F46E5),
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: FFButtonWidget(
                      onPressed: () => _refuserCandidature(app.reference),
                      text: 'Refuser',
                      options: FFButtonOptions(
                        height: 38,
                        padding:
                            EdgeInsetsDirectional.fromSTEB(16, 0, 16, 0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
                        color: Color(0xFFFEF2F2),
                        textStyle:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle),
                                  color: Color(0xFFEF4444),
                                  fontSize: 13,
                                  letterSpacing: 0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                        elevation: 0,
                        borderSide: BorderSide(color: Color(0xFFEF4444), width: 1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: FFButtonWidget(
                      onPressed: () => _validerCandidature(app.reference),
                      text: 'Valider',
                      options: FFButtonOptions(
                        height: 38,
                        padding:
                            EdgeInsetsDirectional.fromSTEB(16, 0, 16, 0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
                        color: Color(0xFF10B981),
                        textStyle:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle),
                                  color: Colors.white,
                                  fontSize: 13,
                                  letterSpacing: 0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                        elevation: 0,
                        borderSide: BorderSide(color: Colors.transparent),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.check_circle_outline_rounded,
              color: Color(0xFF10B981), size: 60),
          SizedBox(height: 12),
          Text(
            message,
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.inter(
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle),
                  color: Color(0xFF6B7280),
                  fontSize: 15,
                  letterSpacing: 0,
                  fontWeight:
                      FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                  fontStyle:
                      FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
          ),
        ],
      ),
    );
  }

  // ── Tab 1 — Candidatures en attente ──────────────────────────────────────

  Widget _buildCandidaturesTab() {
    return StreamBuilder<List<ApplicationsRecord>>(
      stream: queryApplicationsRecord(
        queryBuilder: (q) => q.where('statut', isEqualTo: 'en_attente'),
      ),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Center(
            child: CircularProgressIndicator(
              color: Color(0xFFFF6B35),
            ),
          );
        }
        final apps = snapshot.data!;
        if (apps.isEmpty) {
          return _buildEmptyState('Aucune candidature en attente');
        }
        return ListView.builder(
          padding: EdgeInsets.symmetric(vertical: 8),
          itemCount: apps.length,
          itemBuilder: (_, i) => _buildApplicationCard(apps[i]),
        );
      },
    );
  }

  // ── Tab 2 — Offres de stage ───────────────────────────────────────────────

  Widget _buildOffresTab() {
    return StreamBuilder<List<IntershipsRecord>>(
      stream: queryIntershipsRecord(
        queryBuilder: (q) => q.orderBy('created_at', descending: true),
      ),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Center(child: CircularProgressIndicator(color: Color(0xFFFF6B35)));
        }
        final offres = snapshot.data!;
        if (offres.isEmpty) {
          return _buildEmptyState('Aucune offre de stage');
        }
        return ListView.builder(
          padding: EdgeInsets.symmetric(vertical: 8),
          itemCount: offres.length,
          itemBuilder: (_, i) {
            final o = offres[i];
            final isActive = o.statut == 'active';
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        blurRadius: 8,
                        color: Color(0x1A000000),
                        offset: Offset(0, 2))
                  ],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                  colors: [
                                    Color(0xFFFF6B35),
                                    Color(0xFFFF8C42)
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(Icons.work_rounded,
                                color: Colors.white, size: 22),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(o.titre,
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                        color: Color(0xFF111827))),
                                SizedBox(height: 2),
                                Text(o.entreprise,
                                    style: TextStyle(
                                        color: Color(0xFF6B7280), fontSize: 12)),
                              ],
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: isActive
                                  ? Color(0xFFD1FAE5)
                                  : Color(0xFFFEE2E2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              isActive ? 'Active' : 'Fermée',
                              style: TextStyle(
                                  color: isActive
                                      ? Color(0xFF059669)
                                      : Color(0xFFEF4444),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: FFButtonWidget(
                              onPressed: () async {
                                await o.reference.update({'statut': 'fermee'});
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text('Offre fermée.'),
                                      backgroundColor: Color(0xFFEF4444)),
                                );
                              },
                              text: 'Fermer',
                              options: FFButtonOptions(
                                height: 36,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    12, 0, 12, 0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0, 0, 0, 0),
                                color: Color(0xFFFEF2F2),
                                textStyle: TextStyle(
                                    color: Color(0xFFEF4444),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600),
                                elevation: 0,
                                borderSide: BorderSide(
                                    color: Color(0xFFEF4444), width: 1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: FFButtonWidget(
                              onPressed: () async {
                                await o.reference.update({'statut': 'active'});
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text('Offre activée !'),
                                      backgroundColor: Color(0xFF10B981)),
                                );
                              },
                              text: 'Activer',
                              options: FFButtonOptions(
                                height: 36,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    12, 0, 12, 0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0, 0, 0, 0),
                                color: Color(0xFF10B981),
                                textStyle: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600),
                                elevation: 0,
                                borderSide: BorderSide(color: Colors.transparent),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  // ── Tab 3 — Ressources ────────────────────────────────────────────────────

  Widget _buildRessourcesTab() {
    return StreamBuilder<List<AcademicRecordsRecord>>(
      stream: queryAcademicRecordsRecord(
        queryBuilder: (q) => q
            .where('type', isEqualTo: 'ressource')
            .orderBy('created_at', descending: true),
      ),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Center(
              child: CircularProgressIndicator(color: Color(0xFF7C3AED)));
        }
        final ressources = snapshot.data!;
        if (ressources.isEmpty) {
          return _buildEmptyState('Aucune ressource publiée');
        }
        return ListView.builder(
          padding: EdgeInsets.symmetric(vertical: 8),
          itemCount: ressources.length,
          itemBuilder: (_, i) {
            final r = ressources[i];
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        blurRadius: 8,
                        color: Color(0x1A000000),
                        offset: Offset(0, 2))
                  ],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                              colors: [Color(0xFF7C3AED), Color(0xFF9F67F5)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.menu_book_rounded,
                            color: Colors.white, size: 22),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(r.titre,
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: Color(0xFF111827))),
                            if (r.module.isNotEmpty)
                              Text(r.module,
                                  style: TextStyle(
                                      color: Color(0xFF6B7280), fontSize: 12)),
                            if (r.description.isNotEmpty)
                              Padding(
                                padding: EdgeInsets.only(top: 4),
                                child: Text(r.description,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                        color: Color(0xFF9CA3AF),
                                        fontSize: 12)),
                              ),
                            SizedBox(height: 6),
                            Row(
                              children: [
                                Icon(Icons.remove_red_eye_outlined,
                                    size: 14, color: Color(0xFF9CA3AF)),
                                SizedBox(width: 4),
                                Text('${r.vues} vues',
                                    style: TextStyle(
                                        fontSize: 11,
                                        color: Color(0xFF9CA3AF))),
                                SizedBox(width: 10),
                                Icon(Icons.download_outlined,
                                    size: 14, color: Color(0xFF9CA3AF)),
                                SizedBox(width: 4),
                                Text('${r.telechargements} DL',
                                    style: TextStyle(
                                        fontSize: 11,
                                        color: Color(0xFF9CA3AF))),
                              ],
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete_outline_rounded,
                            color: Color(0xFFEF4444), size: 20),
                        onPressed: () async {
                          final del = await showDialog<bool>(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: Text('Supprimer la ressource ?'),
                              content: Text(
                                  'Cette action est irréversible.'),
                              actions: [
                                TextButton(
                                    onPressed: () =>
                                        Navigator.pop(ctx, false),
                                    child: Text('Annuler')),
                                ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Color(0xFFEF4444)),
                                    onPressed: () =>
                                        Navigator.pop(ctx, true),
                                    child: Text('Supprimer',
                                        style: TextStyle(color: Colors.white))),
                              ],
                            ),
                          );
                          if (del == true) {
                            await r.reference.delete();
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFF5F5F5),
        appBar: AppBar(
          backgroundColor: Color(0xFFF59E0B),
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 22.0,
            buttonSize: 44.0,
            icon: Icon(Icons.arrow_back_rounded, color: Colors.white, size: 24),
            onPressed: () async {
              context.safePop();
            },
          ),
          title: Text(
            'Validations',
            style: FlutterFlowTheme.of(context).headlineSmall.override(
                  font: GoogleFonts.interTight(
                      fontWeight: FontWeight.bold,
                      fontStyle: FlutterFlowTheme.of(context)
                          .headlineSmall
                          .fontStyle),
                  color: Colors.white,
                  fontSize: 20,
                  letterSpacing: 0,
                  fontWeight: FontWeight.bold,
                  fontStyle:
                      FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                ),
          ),
          centerTitle: false,
          elevation: 0,
          bottom: TabBar(
            controller: _tabController,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white60,
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            labelStyle: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                fontSize: 13),
            tabs: [
              Tab(text: 'Candidatures'),
              Tab(text: 'Offres Stage'),
              Tab(text: 'Ressources'),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildCandidaturesTab(),
            _buildOffresTab(),
            _buildRessourcesTab(),
          ],
        ),
      ),
    );
  }
}
