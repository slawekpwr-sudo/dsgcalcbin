.class public Lcom/yanhua/femv2/ui/ActionSheet;
.super Landroid/app/Dialog;
.source "ActionSheet.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;
    }
.end annotation


# instance fields
.field private cancel:Ljava/lang/String;

.field private cancelButton:Landroid/widget/Button;

.field private cancelHeight:I

.field private cancelListener:Landroid/view/View$OnClickListener;

.field private cancelTextColor:I

.field private cancelTextSize:I

.field private context:Landroid/content/Context;

.field private marginBottom:I

.field private parentLayout:Landroid/widget/LinearLayout;

.field private sheetHeight:I

.field private sheetList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/widget/Button;",
            ">;"
        }
    .end annotation
.end field

.field private sheetListenerList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View$OnClickListener;",
            ">;"
        }
    .end annotation
.end field

.field private sheetTextColor:I

.field private sheetTextList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private sheetTextSize:I

.field private title:Ljava/lang/String;

.field private titleHeight:I

.field private titleTextColor:I

.field private titleTextSize:I

.field private titleTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const v0, 0x7f110001

    .line 71
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 72
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 76
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 77
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->init(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/ui/ActionSheet;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/ActionSheet;->addSheet(Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/ui/ActionSheet;)Lcom/yanhua/femv2/ui/ActionSheet;
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/ActionSheet;->createDialog()Lcom/yanhua/femv2/ui/ActionSheet;

    move-result-object p0

    return-object p0
.end method

.method private addSheet(Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetTextList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 186
    iget-object p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetListenerList:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private createDialog()Lcom/yanhua/femv2/ui/ActionSheet;
    .locals 11

    .line 101
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet;->parentLayout:Landroid/widget/LinearLayout;

    .line 102
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet;->parentLayout:Landroid/widget/LinearLayout;

    const-string v1, "#00000000"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 103
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet;->parentLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 105
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet;->title:Ljava/lang/String;

    const/16 v2, 0x11

    const/4 v3, -0x1

    if-eqz v0, :cond_0

    .line 106
    new-instance v0, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/yanhua/femv2/ui/ActionSheet;->context:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet;->titleTextView:Landroid/widget/TextView;

    .line 107
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 108
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet;->titleTextView:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/yanhua/femv2/ui/ActionSheet;->title:Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 109
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet;->titleTextView:Landroid/widget/TextView;

    iget v4, p0, Lcom/yanhua/femv2/ui/ActionSheet;->titleTextColor:I

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 110
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet;->titleTextView:Landroid/widget/TextView;

    iget v4, p0, Lcom/yanhua/femv2/ui/ActionSheet;->titleTextSize:I

    int-to-float v4, v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 111
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet;->titleTextView:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/yanhua/femv2/ui/ActionSheet;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f08009f

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 112
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    iget v4, p0, Lcom/yanhua/femv2/ui/ActionSheet;->titleHeight:I

    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 114
    iget-object v4, p0, Lcom/yanhua/femv2/ui/ActionSheet;->parentLayout:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/yanhua/femv2/ui/ActionSheet;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v4, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    const/4 v0, 0x0

    const/4 v4, 0x0

    .line 116
    :goto_0
    iget-object v5, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetTextList:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    const v6, 0x7f0800a1

    if-ge v4, v5, :cond_8

    const/high16 v5, 0x3f800000    # 1.0f

    if-nez v4, :cond_1

    .line 117
    iget-object v7, p0, Lcom/yanhua/femv2/ui/ActionSheet;->title:Ljava/lang/String;

    if-eqz v7, :cond_1

    .line 118
    new-instance v7, Landroid/view/View;

    iget-object v8, p0, Lcom/yanhua/femv2/ui/ActionSheet;->context:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const-string v8, "#eeeeee"

    .line 119
    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackgroundColor(I)V

    .line 120
    iget-object v8, p0, Lcom/yanhua/femv2/ui/ActionSheet;->parentLayout:Landroid/widget/LinearLayout;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    .line 121
    invoke-direct {p0, v5}, Lcom/yanhua/femv2/ui/ActionSheet;->dp2px(F)I

    move-result v10

    invoke-direct {v9, v3, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 120
    invoke-virtual {v8, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    :cond_1
    new-instance v7, Landroid/widget/Button;

    iget-object v8, p0, Lcom/yanhua/femv2/ui/ActionSheet;->context:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 125
    invoke-virtual {v7, v2}, Landroid/widget/Button;->setGravity(I)V

    .line 126
    iget-object v8, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetTextList:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 127
    iget v8, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetTextColor:I

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setTextColor(I)V

    .line 128
    iget v8, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetTextSize:I

    int-to-float v8, v8

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setTextSize(F)V

    .line 129
    iget-object v8, p0, Lcom/yanhua/femv2/ui/ActionSheet;->title:Ljava/lang/String;

    const v9, 0x7f08009b

    const v10, 0x7f0800b7

    if-eqz v8, :cond_3

    .line 130
    iget-object v6, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetTextList:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    sub-int/2addr v6, v1

    if-ne v4, v6, :cond_2

    .line 131
    iget-object v6, p0, Lcom/yanhua/femv2/ui/ActionSheet;->context:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v9}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 133
    :cond_2
    iget-object v6, p0, Lcom/yanhua/femv2/ui/ActionSheet;->context:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v10}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 136
    :cond_3
    iget-object v8, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetTextList:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ne v8, v1, :cond_4

    .line 137
    iget-object v8, p0, Lcom/yanhua/femv2/ui/ActionSheet;->context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    :cond_4
    if-nez v4, :cond_5

    .line 140
    iget-object v6, p0, Lcom/yanhua/femv2/ui/ActionSheet;->context:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v8, 0x7f08009e

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 141
    :cond_5
    iget-object v6, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetTextList:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    sub-int/2addr v6, v1

    if-ne v4, v6, :cond_6

    .line 142
    iget-object v6, p0, Lcom/yanhua/femv2/ui/ActionSheet;->context:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v9}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 144
    :cond_6
    iget-object v6, p0, Lcom/yanhua/femv2/ui/ActionSheet;->context:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v10}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 148
    :goto_1
    iget-object v6, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetListenerList:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View$OnClickListener;

    invoke-virtual {v7, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 149
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    iget v8, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetHeight:I

    invoke-direct {v6, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 151
    iget-object v8, p0, Lcom/yanhua/femv2/ui/ActionSheet;->parentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    iget-object v6, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetList:Ljava/util/ArrayList;

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 154
    iget-object v6, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetTextList:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    sub-int/2addr v6, v1

    if-eq v4, v6, :cond_7

    .line 155
    new-instance v6, Landroid/view/View;

    iget-object v7, p0, Lcom/yanhua/femv2/ui/ActionSheet;->context:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const-string v7, "#aaaaaa"

    .line 156
    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackgroundColor(I)V

    .line 157
    iget-object v7, p0, Lcom/yanhua/femv2/ui/ActionSheet;->parentLayout:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 158
    invoke-direct {p0, v5}, Lcom/yanhua/femv2/ui/ActionSheet;->dp2px(F)I

    move-result v5

    invoke-direct {v8, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 157
    invoke-virtual {v7, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 162
    :cond_8
    new-instance v4, Landroid/widget/Button;

    iget-object v5, p0, Lcom/yanhua/femv2/ui/ActionSheet;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelButton:Landroid/widget/Button;

    .line 163
    iget-object v4, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelButton:Landroid/widget/Button;

    invoke-virtual {v4, v2}, Landroid/widget/Button;->setGravity(I)V

    .line 164
    iget-object v2, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelButton:Landroid/widget/Button;

    iget-object v4, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancel:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 165
    iget-object v2, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelButton:Landroid/widget/Button;

    iget v4, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelTextColor:I

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setTextColor(I)V

    .line 166
    iget-object v2, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelButton:Landroid/widget/Button;

    iget v4, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelTextSize:I

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setTextSize(F)V

    .line 167
    iget-object v2, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelButton:Landroid/widget/Button;

    iget-object v4, p0, Lcom/yanhua/femv2/ui/ActionSheet;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 168
    iget-object v2, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelButton:Landroid/widget/Button;

    iget-object v4, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 169
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v4, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelHeight:I

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 171
    invoke-direct {p0, v3}, Lcom/yanhua/femv2/ui/ActionSheet;->dp2px(F)I

    move-result v3

    invoke-virtual {v2, v0, v3, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 172
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet;->parentLayout:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelButton:Landroid/widget/Button;

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/ActionSheet;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v2, 0x50

    invoke-virtual {v0, v2}, Landroid/view/Window;->setGravity(I)V

    .line 175
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/ActionSheet;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v2, p0, Lcom/yanhua/femv2/ui/ActionSheet;->marginBottom:I

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 176
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/ActionSheet;->show()V

    .line 177
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet;->parentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/ActionSheet;->setContentView(Landroid/view/View;)V

    .line 178
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/ui/ActionSheet;->setCancelable(Z)V

    .line 179
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/ui/ActionSheet;->setCanceledOnTouchOutside(Z)V

    return-object p0
.end method

.method private dp2px(F)I
    .locals 1

    .line 242
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private init(Landroid/content/Context;)V
    .locals 1

    .line 81
    iput-object p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->context:Landroid/content/Context;

    const-string p1, "#aaaaaa"

    .line 84
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->titleTextColor:I

    const-string p1, "#666666"

    .line 85
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelTextColor:I

    .line 86
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetTextColor:I

    const/16 p1, 0xe

    .line 87
    iput p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->titleTextSize:I

    const/16 p1, 0x10

    .line 88
    iput p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelTextSize:I

    .line 89
    iput p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetTextSize:I

    const/high16 p1, 0x42200000    # 40.0f

    .line 90
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->dp2px(F)I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/ui/ActionSheet;->titleHeight:I

    .line 91
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->dp2px(F)I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelHeight:I

    .line 92
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->dp2px(F)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetHeight:I

    const/high16 p1, 0x41200000    # 10.0f

    .line 93
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->dp2px(F)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->marginBottom:I

    .line 95
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetList:Ljava/util/ArrayList;

    .line 96
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetTextList:Ljava/util/ArrayList;

    .line 97
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetListenerList:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public addCancelListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 238
    iput-object p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setCancel(Ljava/lang/String;)V
    .locals 0

    .line 190
    iput-object p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancel:Ljava/lang/String;

    return-void
.end method

.method public setCancelHeight(I)V
    .locals 0

    int-to-float p1, p1

    .line 194
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->dp2px(F)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelHeight:I

    return-void
.end method

.method public setCancelTextColor(I)V
    .locals 0

    .line 198
    iput p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelTextColor:I

    return-void
.end method

.method public setCancelTextSize(I)V
    .locals 0

    .line 202
    iput p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->cancelTextSize:I

    return-void
.end method

.method public setMargin(I)V
    .locals 0

    int-to-float p1, p1

    .line 234
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->dp2px(F)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->marginBottom:I

    return-void
.end method

.method public setSheetHeight(I)V
    .locals 0

    int-to-float p1, p1

    .line 206
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->dp2px(F)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetHeight:I

    return-void
.end method

.method public setSheetTextColor(I)V
    .locals 0

    .line 210
    iput p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetTextColor:I

    return-void
.end method

.method public setSheetTextSize(I)V
    .locals 0

    .line 214
    iput p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->sheetTextSize:I

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 218
    iput-object p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->title:Ljava/lang/String;

    return-void
.end method

.method public setTitleHeight(I)V
    .locals 0

    .line 222
    iput p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->titleHeight:I

    return-void
.end method

.method public setTitleTextColor(I)V
    .locals 0

    .line 226
    iput p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->titleTextColor:I

    return-void
.end method

.method public setTitleTextSize(I)V
    .locals 0

    .line 230
    iput p1, p0, Lcom/yanhua/femv2/ui/ActionSheet;->titleTextSize:I

    return-void
.end method
