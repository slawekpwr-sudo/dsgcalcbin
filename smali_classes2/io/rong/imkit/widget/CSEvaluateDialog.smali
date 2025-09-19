.class public Lio/rong/imkit/widget/CSEvaluateDialog;
.super Landroid/app/AlertDialog;
.source "CSEvaluateDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CSEvaluateDialog"


# instance fields
.field private mClickListener:Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;

.field private mResolved:Z

.field private mSolveStatus:Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

.field private mStars:I

.field private mTargetId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 30
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/CSEvaluateDialog;->setCanceledOnTouchOutside(Z)V

    .line 31
    iput-object p2, p0, Lio/rong/imkit/widget/CSEvaluateDialog;->mTargetId:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/widget/CSEvaluateDialog;)Z
    .locals 0

    .line 20
    iget-boolean p0, p0, Lio/rong/imkit/widget/CSEvaluateDialog;->mResolved:Z

    return p0
.end method

.method static synthetic access$002(Lio/rong/imkit/widget/CSEvaluateDialog;Z)Z
    .locals 0

    .line 20
    iput-boolean p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog;->mResolved:Z

    return p1
.end method

.method static synthetic access$100(Lio/rong/imkit/widget/CSEvaluateDialog;)Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;
    .locals 0

    .line 20
    iget-object p0, p0, Lio/rong/imkit/widget/CSEvaluateDialog;->mClickListener:Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;

    return-object p0
.end method

.method static synthetic access$200(Lio/rong/imkit/widget/CSEvaluateDialog;)Ljava/lang/String;
    .locals 0

    .line 20
    iget-object p0, p0, Lio/rong/imkit/widget/CSEvaluateDialog;->mTargetId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lio/rong/imkit/widget/CSEvaluateDialog;)I
    .locals 0

    .line 20
    iget p0, p0, Lio/rong/imkit/widget/CSEvaluateDialog;->mStars:I

    return p0
.end method

.method static synthetic access$302(Lio/rong/imkit/widget/CSEvaluateDialog;I)I
    .locals 0

    .line 20
    iput p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog;->mStars:I

    return p1
.end method

.method static synthetic access$400(Lio/rong/imkit/widget/CSEvaluateDialog;)Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;
    .locals 0

    .line 20
    iget-object p0, p0, Lio/rong/imkit/widget/CSEvaluateDialog;->mSolveStatus:Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    return-object p0
.end method

.method static synthetic access$402(Lio/rong/imkit/widget/CSEvaluateDialog;Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;)Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;
    .locals 0

    .line 20
    iput-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog;->mSolveStatus:Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    return-object p1
.end method


# virtual methods
.method public destroy()V
    .locals 0

    .line 266
    invoke-virtual {p0}, Lio/rong/imkit/widget/CSEvaluateDialog;->dismiss()V

    return-void
.end method

.method public setClickListener(Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog;->mClickListener:Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;

    return-void
.end method

.method public setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 271
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    return-void
.end method

.method public showRobot(Z)V
    .locals 3

    .line 44
    invoke-virtual {p0}, Lio/rong/imkit/widget/CSEvaluateDialog;->show()V

    .line 45
    sget v0, Lio/rong/imkit/R$layout;->rc_cs_alert_robot_evaluation:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->setContentView(I)V

    .line 46
    sget v0, Lio/rong/imkit/R$id;->rc_cs_yes_no:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    .line 48
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setSelected(Z)V

    .line 49
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setSelected(Z)V

    goto :goto_0

    .line 51
    :cond_0
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setSelected(Z)V

    .line 52
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setSelected(Z)V

    .line 54
    :goto_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    if-ge v2, p1, :cond_1

    .line 55
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 56
    new-instance v1, Lio/rong/imkit/widget/CSEvaluateDialog$1;

    invoke-direct {v1, p0, v0}, Lio/rong/imkit/widget/CSEvaluateDialog$1;-><init>(Lio/rong/imkit/widget/CSEvaluateDialog;Landroid/widget/LinearLayout;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 72
    :cond_1
    sget p1, Lio/rong/imkit/R$id;->rc_btn_cancel:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/CSEvaluateDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lio/rong/imkit/widget/CSEvaluateDialog$2;

    invoke-direct {v0, p0}, Lio/rong/imkit/widget/CSEvaluateDialog$2;-><init>(Lio/rong/imkit/widget/CSEvaluateDialog;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 80
    sget p1, Lio/rong/imkit/R$id;->rc_btn_ok:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/CSEvaluateDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lio/rong/imkit/widget/CSEvaluateDialog$3;

    invoke-direct {v0, p0}, Lio/rong/imkit/widget/CSEvaluateDialog$3;-><init>(Lio/rong/imkit/widget/CSEvaluateDialog;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public showStar(Ljava/lang/String;)V
    .locals 4

    .line 96
    invoke-virtual {p0}, Lio/rong/imkit/widget/CSEvaluateDialog;->show()V

    .line 98
    sget v0, Lio/rong/imkit/R$layout;->rc_cs_alert_human_evaluation:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->setContentView(I)V

    .line 99
    sget v0, Lio/rong/imkit/R$id;->rc_cs_stars:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    .line 100
    :goto_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 101
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-gez v1, :cond_0

    const/4 v3, 0x1

    .line 103
    invoke-virtual {v2, v3}, Landroid/view/View;->setSelected(Z)V

    .line 105
    :cond_0
    new-instance v3, Lio/rong/imkit/widget/CSEvaluateDialog$4;

    invoke-direct {v3, p0, v0}, Lio/rong/imkit/widget/CSEvaluateDialog$4;-><init>(Lio/rong/imkit/widget/CSEvaluateDialog;Landroid/widget/LinearLayout;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 127
    :cond_1
    sget v0, Lio/rong/imkit/R$id;->rc_btn_cancel:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lio/rong/imkit/widget/CSEvaluateDialog$5;

    invoke-direct {v1, p0}, Lio/rong/imkit/widget/CSEvaluateDialog$5;-><init>(Lio/rong/imkit/widget/CSEvaluateDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 135
    sget v0, Lio/rong/imkit/R$id;->rc_btn_ok:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lio/rong/imkit/widget/CSEvaluateDialog$6;

    invoke-direct {v1, p0, p1}, Lio/rong/imkit/widget/CSEvaluateDialog$6;-><init>(Lio/rong/imkit/widget/CSEvaluateDialog;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public showStarMessage(Z)V
    .locals 11

    .line 151
    invoke-virtual {p0}, Lio/rong/imkit/widget/CSEvaluateDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$layout;->rc_cs_evaluate:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 152
    invoke-virtual {p0, v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->setView(Landroid/view/View;)V

    .line 153
    invoke-virtual {p0}, Lio/rong/imkit/widget/CSEvaluateDialog;->show()V

    .line 154
    invoke-virtual {p0}, Lio/rong/imkit/widget/CSEvaluateDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 155
    invoke-virtual {p0}, Lio/rong/imkit/widget/CSEvaluateDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$layout;->rc_cs_evaluate:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setContentView(I)V

    goto :goto_0

    :cond_0
    const-string v0, "CSEvaluateDialog"

    const-string v1, "getWindow is null."

    .line 157
    invoke-static {v0, v1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    :goto_0
    sget v0, Lio/rong/imkit/R$id;->rc_rating_bar:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RatingBar;

    .line 161
    sget v1, Lio/rong/imkit/R$id;->rc_evaluate_level:I

    invoke-virtual {p0, v1}, Lio/rong/imkit/widget/CSEvaluateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 162
    sget v2, Lio/rong/imkit/R$id;->rc_cs_resolved_or_not:I

    invoke-virtual {p0, v2}, Lio/rong/imkit/widget/CSEvaluateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 163
    sget v3, Lio/rong/imkit/R$id;->rc_resolve_progress:I

    invoke-virtual {p0, v3}, Lio/rong/imkit/widget/CSEvaluateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 164
    sget v4, Lio/rong/imkit/R$id;->rc_cs_resolved:I

    invoke-virtual {p0, v4}, Lio/rong/imkit/widget/CSEvaluateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 165
    sget v5, Lio/rong/imkit/R$id;->rc_cs_resolving:I

    invoke-virtual {p0, v5}, Lio/rong/imkit/widget/CSEvaluateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ImageView;

    .line 166
    sget v6, Lio/rong/imkit/R$id;->rc_cs_unresolved:I

    invoke-virtual {p0, v6}, Lio/rong/imkit/widget/CSEvaluateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    .line 167
    sget v7, Lio/rong/imkit/R$id;->rc_cs_evaluate_content:I

    invoke-virtual {p0, v7}, Lio/rong/imkit/widget/CSEvaluateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/EditText;

    .line 168
    sget v8, Lio/rong/imkit/R$id;->rc_close_button:I

    invoke-virtual {p0, v8}, Lio/rong/imkit/widget/CSEvaluateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/ImageView;

    .line 169
    sget v9, Lio/rong/imkit/R$id;->rc_submit_button:I

    invoke-virtual {p0, v9}, Lio/rong/imkit/widget/CSEvaluateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    const/4 v10, 0x5

    .line 171
    iput v10, p0, Lio/rong/imkit/widget/CSEvaluateDialog;->mStars:I

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 174
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 175
    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 176
    sget-object p1, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->RESOLVED:Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    iput-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog;->mSolveStatus:Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    goto :goto_1

    :cond_1
    const/16 p1, 0x8

    .line 178
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 179
    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 182
    :goto_1
    new-instance p1, Lio/rong/imkit/widget/CSEvaluateDialog$7;

    invoke-direct {p1, p0, v1}, Lio/rong/imkit/widget/CSEvaluateDialog$7;-><init>(Lio/rong/imkit/widget/CSEvaluateDialog;Landroid/widget/TextView;)V

    invoke-virtual {v0, p1}, Landroid/widget/RatingBar;->setOnRatingBarChangeListener(Landroid/widget/RatingBar$OnRatingBarChangeListener;)V

    .line 205
    new-instance p1, Lio/rong/imkit/widget/CSEvaluateDialog$8;

    invoke-direct {p1, p0}, Lio/rong/imkit/widget/CSEvaluateDialog$8;-><init>(Lio/rong/imkit/widget/CSEvaluateDialog;)V

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 211
    new-instance p1, Lio/rong/imkit/widget/CSEvaluateDialog$9;

    invoke-direct {p1, p0, v4, v5, v6}, Lio/rong/imkit/widget/CSEvaluateDialog$9;-><init>(Lio/rong/imkit/widget/CSEvaluateDialog;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;)V

    invoke-virtual {v4, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 220
    new-instance p1, Lio/rong/imkit/widget/CSEvaluateDialog$10;

    invoke-direct {p1, p0, v4, v5, v6}, Lio/rong/imkit/widget/CSEvaluateDialog$10;-><init>(Lio/rong/imkit/widget/CSEvaluateDialog;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;)V

    invoke-virtual {v5, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 229
    new-instance p1, Lio/rong/imkit/widget/CSEvaluateDialog$11;

    invoke-direct {p1, p0, v4, v5, v6}, Lio/rong/imkit/widget/CSEvaluateDialog$11;-><init>(Lio/rong/imkit/widget/CSEvaluateDialog;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;)V

    invoke-virtual {v6, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 238
    new-instance p1, Lio/rong/imkit/widget/CSEvaluateDialog$12;

    invoke-direct {p1, p0}, Lio/rong/imkit/widget/CSEvaluateDialog$12;-><init>(Lio/rong/imkit/widget/CSEvaluateDialog;)V

    invoke-virtual {v7, p1}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 244
    new-instance p1, Lio/rong/imkit/widget/CSEvaluateDialog$13;

    invoke-direct {p1, p0, v7}, Lio/rong/imkit/widget/CSEvaluateDialog$13;-><init>(Lio/rong/imkit/widget/CSEvaluateDialog;Landroid/widget/EditText;)V

    invoke-virtual {v8, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 253
    new-instance p1, Lio/rong/imkit/widget/CSEvaluateDialog$14;

    invoke-direct {p1, p0, v7}, Lio/rong/imkit/widget/CSEvaluateDialog$14;-><init>(Lio/rong/imkit/widget/CSEvaluateDialog;Landroid/widget/EditText;)V

    invoke-virtual {v9, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
