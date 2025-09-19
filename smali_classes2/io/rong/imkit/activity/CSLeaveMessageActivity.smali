.class public Lio/rong/imkit/activity/CSLeaveMessageActivity;
.super Lio/rong/imkit/RongBaseNoActionbarActivity;
.source "CSLeaveMessageActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CSLeaveMessageActivity"


# instance fields
.field private mEditList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/widget/EditText;",
            ">;"
        }
    .end annotation
.end field

.field private mItemList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/rong/imlib/model/CSLMessageItem;",
            ">;"
        }
    .end annotation
.end field

.field private mTargetId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Lio/rong/imkit/RongBaseNoActionbarActivity;-><init>()V

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity;->mEditList:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/activity/CSLeaveMessageActivity;)Ljava/util/ArrayList;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity;->mEditList:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$100(Lio/rong/imkit/activity/CSLeaveMessageActivity;)Ljava/lang/String;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity;->mTargetId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lio/rong/imkit/activity/CSLeaveMessageActivity;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->hideSoftInputKeyboard()V

    return-void
.end method

.method private addItemToContainer(Landroid/widget/LinearLayout;)V
    .locals 11

    .line 104
    iget-object v0, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity;->mItemList:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 107
    :goto_0
    iget-object v2, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 108
    iget-object v2, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imlib/model/CSLMessageItem;

    .line 109
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 110
    invoke-virtual {v2}, Lio/rong/imlib/model/CSLMessageItem;->getType()Ljava/lang/String;

    move-result-object v4

    const-string v5, "text"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/high16 v6, 0x42340000    # 45.0f

    const/4 v7, -0x2

    const/4 v8, 0x1

    const/4 v9, -0x1

    if-eqz v4, :cond_1

    .line 111
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v6}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v10

    invoke-direct {v4, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 112
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    goto :goto_1

    .line 114
    :cond_1
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 115
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    :goto_1
    if-lez v1, :cond_2

    const/high16 v10, 0x3f800000    # 1.0f

    .line 118
    invoke-static {v10}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v10

    invoke-virtual {v4, v0, v10, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 120
    :cond_2
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 121
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 124
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v6}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v6

    invoke-direct {v10, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41600000    # 14.0f

    .line 125
    invoke-static {v6}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v7

    invoke-virtual {v10, v7, v0, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 126
    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    invoke-virtual {p0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    sget v10, Lio/rong/imkit/R$color;->rc_text_color_primary:I

    invoke-virtual {v7, v10}, Landroid/content/res/Resources;->getColor(I)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41800000    # 16.0f

    .line 128
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v7, 0x10

    .line 129
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 130
    invoke-virtual {v2}, Lio/rong/imlib/model/CSLMessageItem;->getTitle()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 131
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 135
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 137
    invoke-virtual {v2}, Lio/rong/imlib/model/CSLMessageItem;->getDefaultText()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 138
    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setBackgroundColor(I)V

    .line 139
    invoke-virtual {v2}, Lio/rong/imlib/model/CSLMessageItem;->getType()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/high16 v5, 0x41200000    # 10.0f

    .line 140
    invoke-static {v5}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v5

    invoke-static {v6}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v6

    invoke-virtual {v7, v5, v0, v6, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    const/16 v5, 0x13

    .line 141
    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setGravity(I)V

    .line 142
    invoke-virtual {v4, v8}, Landroid/widget/EditText;->setMaxLines(I)V

    const/16 v5, 0x14

    .line 143
    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setMaxEms(I)V

    .line 144
    invoke-virtual {v4}, Landroid/widget/EditText;->setSingleLine()V

    goto :goto_2

    .line 146
    :cond_3
    invoke-virtual {v7, v0, v0, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    const/16 v5, 0x33

    .line 147
    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setGravity(I)V

    .line 148
    invoke-static {v6}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v5

    invoke-virtual {v4, v5, v0, v0, v0}, Landroid/widget/EditText;->setPadding(IIII)V

    const v5, 0x20001

    .line 149
    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setInputType(I)V

    const/4 v5, 0x3

    .line 150
    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setMinLines(I)V

    .line 151
    invoke-virtual {v2}, Lio/rong/imlib/model/CSLMessageItem;->getMax()I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setMaxEms(I)V

    .line 152
    invoke-virtual {v4, v8}, Landroid/widget/EditText;->setVerticalScrollBarEnabled(Z)V

    .line 153
    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setMaxLines(I)V

    new-array v5, v8, [Landroid/text/InputFilter;

    .line 154
    new-instance v6, Landroid/text/InputFilter$LengthFilter;

    invoke-virtual {v2}, Lio/rong/imlib/model/CSLMessageItem;->getMax()I

    move-result v8

    invoke-direct {v6, v8}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v6, v5, v0

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 156
    :goto_2
    invoke-virtual {p0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lio/rong/imkit/R$dimen;->rc_conversation_item_name_size:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    invoke-virtual {v4, v0, v5}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 157
    invoke-virtual {p0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lio/rong/imkit/R$color;->rc_text_color_primary:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setTextColor(I)V

    .line 158
    invoke-virtual {v2}, Lio/rong/imlib/model/CSLMessageItem;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/EditText;->setTag(Ljava/lang/Object;)V

    .line 159
    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    iget-object v2, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity;->mEditList:Ljava/util/ArrayList;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 161
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 163
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_4
    return-void
.end method

.method private hideSoftInputKeyboard()V
    .locals 3

    const-string v0, "input_method"

    .line 263
    invoke-virtual {p0, v0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 264
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodManager;->isActive()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 265
    invoke-virtual {p0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 266
    invoke-virtual {p0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    return-void
.end method

.method private isMobile(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "^((13[0-9])|(15[0-9])|(18[0-9])|(14[7])|(17[0|6|7|8]))\\d{8}$"

    .line 220
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 221
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 222
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result p1

    return p1
.end method


# virtual methods
.method public getItemConfig(Ljava/lang/String;)Lio/rong/imlib/model/CSLMessageItem;
    .locals 3

    .line 205
    iget-object v0, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/model/CSLMessageItem;

    .line 206
    invoke-virtual {v1}, Lio/rong/imlib/model/CSLMessageItem;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public isContentValid()Z
    .locals 7

    .line 171
    iget-object v0, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity;->mEditList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 172
    invoke-virtual {v1}, Landroid/widget/EditText;->getTag()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "CSLeaveMessageActivity"

    const/4 v5, 0x0

    if-nez v3, :cond_1

    const-string v0, "tag is null !"

    .line 174
    invoke-static {v4, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v5

    .line 177
    :cond_1
    invoke-virtual {p0, v3}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->getItemConfig(Ljava/lang/String;)Lio/rong/imlib/model/CSLMessageItem;

    move-result-object v3

    if-nez v3, :cond_2

    const-string v0, "config is null !"

    .line 179
    invoke-static {v4, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v5

    .line 182
    :cond_2
    invoke-virtual {v3}, Lio/rong/imlib/model/CSLMessageItem;->isRequired()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 183
    invoke-virtual {p0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v3}, Lio/rong/imlib/model/CSLMessageItem;->getMessage()Ljava/util/Map;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/CSLMessageItem$RemindType;->EMPTY:Lio/rong/imlib/model/CSLMessageItem$RemindType;

    invoke-virtual {v2}, Lio/rong/imlib/model/CSLMessageItem$RemindType;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return v5

    .line 185
    :cond_3
    invoke-virtual {v3}, Lio/rong/imlib/model/CSLMessageItem;->getVerification()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-interface {v4}, Landroid/text/Editable;->length()I

    move-result v4

    if-lez v4, :cond_6

    .line 187
    invoke-virtual {v3}, Lio/rong/imlib/model/CSLMessageItem;->getVerification()Ljava/lang/String;

    move-result-object v4

    const-string v6, "phone"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 188
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->isMobile(Ljava/lang/String;)Z

    move-result v2

    goto :goto_0

    .line 189
    :cond_4
    invoke-virtual {v3}, Lio/rong/imlib/model/CSLMessageItem;->getVerification()Ljava/lang/String;

    move-result-object v4

    const-string v6, "email"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 190
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->isEmail(Ljava/lang/String;)Z

    move-result v2

    :cond_5
    :goto_0
    if-nez v2, :cond_0

    .line 193
    invoke-virtual {p0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v3}, Lio/rong/imlib/model/CSLMessageItem;->getMessage()Ljava/util/Map;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/CSLMessageItem$RemindType;->WRONG_FORMAT:Lio/rong/imlib/model/CSLMessageItem$RemindType;

    invoke-virtual {v2}, Lio/rong/imlib/model/CSLMessageItem$RemindType;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return v5

    .line 196
    :cond_6
    invoke-virtual {v3}, Lio/rong/imlib/model/CSLMessageItem;->getMax()I

    move-result v2

    if-lez v2, :cond_0

    invoke-virtual {v1}, Landroid/widget/EditText;->length()I

    move-result v1

    invoke-virtual {v3}, Lio/rong/imlib/model/CSLMessageItem;->getMax()I

    move-result v2

    if-le v1, v2, :cond_0

    .line 197
    invoke-virtual {p0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v3}, Lio/rong/imlib/model/CSLMessageItem;->getMessage()Ljava/util/Map;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/CSLMessageItem$RemindType;->OVER_LENGTH:Lio/rong/imlib/model/CSLMessageItem$RemindType;

    invoke-virtual {v2}, Lio/rong/imlib/model/CSLMessageItem$RemindType;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return v5

    :cond_7
    return v2
.end method

.method public isEmail(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "^([a-zA-Z0-9_\\-\\.]+)@((\\[[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3}\\.)|(([a-zA-Z0-9\\-]+\\.)+))([a-zA-Z]{2,4}|[0-9]{1,3})(\\]?)$"

    .line 233
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 234
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 236
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result p1

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 48
    invoke-super {p0, p1}, Lio/rong/imkit/RongBaseNoActionbarActivity;->onCreate(Landroid/os/Bundle;)V

    .line 49
    sget p1, Lio/rong/imkit/R$layout;->rc_cs_leave_message:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->setContentView(I)V

    .line 51
    invoke-virtual {p0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "targetId"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity;->mTargetId:Ljava/lang/String;

    .line 53
    invoke-virtual {p0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v0, "itemList"

    .line 55
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity;->mItemList:Ljava/util/ArrayList;

    .line 58
    :cond_0
    sget p1, Lio/rong/imkit/R$id;->rc_btn_cancel:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 60
    sget v0, Lio/rong/imkit/R$id;->rc_content:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 61
    invoke-direct {p0, v0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->addItemToContainer(Landroid/widget/LinearLayout;)V

    .line 63
    sget v0, Lio/rong/imkit/R$id;->rc_submit_message:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 64
    new-instance v1, Lio/rong/imkit/activity/CSLeaveMessageActivity$1;

    invoke-direct {v1, p0}, Lio/rong/imkit/activity/CSLeaveMessageActivity$1;-><init>(Lio/rong/imkit/activity/CSLeaveMessageActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    new-instance v0, Lio/rong/imkit/activity/CSLeaveMessageActivity$2;

    invoke-direct {v0, p0}, Lio/rong/imkit/activity/CSLeaveMessageActivity$2;-><init>(Lio/rong/imkit/activity/CSLeaveMessageActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    invoke-static {}, Lio/rong/eventbus/EventBus;->getDefault()Lio/rong/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lio/rong/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 273
    invoke-super {p0}, Lio/rong/imkit/RongBaseNoActionbarActivity;->onDestroy()V

    .line 274
    invoke-static {}, Lio/rong/eventbus/EventBus;->getDefault()Lio/rong/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/rong/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public final onEventMainThread(Lio/rong/imkit/model/Event$CSTerminateEvent;)V
    .locals 4

    .line 240
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 241
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 242
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 243
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 244
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 246
    sget v2, Lio/rong/imkit/R$layout;->rc_cs_alert_warning:I

    invoke-virtual {v1, v2}, Landroid/view/Window;->setContentView(I)V

    .line 247
    sget v2, Lio/rong/imkit/R$id;->rc_cs_msg:I

    invoke-virtual {v1, v2}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 248
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$CSTerminateEvent;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 250
    sget v2, Lio/rong/imkit/R$id;->rc_btn_ok:I

    invoke-virtual {v1, v2}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lio/rong/imkit/activity/CSLeaveMessageActivity$3;

    invoke-direct {v2, p0, v0, p1}, Lio/rong/imkit/activity/CSLeaveMessageActivity$3;-><init>(Lio/rong/imkit/activity/CSLeaveMessageActivity;Landroid/app/AlertDialog;Lio/rong/imkit/model/Event$CSTerminateEvent;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method
