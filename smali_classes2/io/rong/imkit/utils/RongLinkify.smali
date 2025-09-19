.class public Lio/rong/imkit/utils/RongLinkify;
.super Ljava/lang/Object;
.source "RongLinkify.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/utils/RongLinkify$LinkSpec;,
        Lio/rong/imkit/utils/RongLinkify$TransformFilter;,
        Lio/rong/imkit/utils/RongLinkify$MatchFilter;
    }
.end annotation


# static fields
.field public static final ALL:I = 0xf

.field public static final EMAIL_ADDRESSES:I = 0x2

.field public static final MAP_ADDRESSES:I = 0x8

.field private static final PHONE_NUMBER:Ljava/util/regex/Pattern;

.field public static final PHONE_NUMBERS:I = 0x4

.field private static final PHONE_NUMBER_MINIMUM_DIGITS:I = 0x5

.field private static final PHONE_NUMBER_REGEX:Ljava/lang/String; = "(\\d{2,}-\\d{5,})|(\\d{7,})"

.field public static final WEB_URL:Ljava/util/regex/Pattern;

.field public static final WEB_URLS:I = 0x1

.field private static final WEB_URL_REGEX:Ljava/lang/String; = "[-a-zA-Z0-9+&@#/%?=~_|!:.,;]*\\.[-a-zA-Z0-9+&@#%=~_|]{2,4}(:[0-9]{1,5})?(/[-a-zA-Z0-9+&@#/%?=~_|!:,;]*)*"

.field public static final sPhoneNumberMatchFilter:Landroid/text/util/Linkify$MatchFilter;

.field public static final sPhoneNumberTransformFilter:Landroid/text/util/Linkify$TransformFilter;

.field public static final sUrlMatchFilter:Landroid/text/util/Linkify$MatchFilter;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 105
    sget-object v0, Landroid/util/Patterns;->WEB_URL:Ljava/util/regex/Pattern;

    sput-object v0, Lio/rong/imkit/utils/RongLinkify;->WEB_URL:Ljava/util/regex/Pattern;

    .line 108
    sget-object v0, Landroid/util/Patterns;->PHONE:Ljava/util/regex/Pattern;

    sput-object v0, Lio/rong/imkit/utils/RongLinkify;->PHONE_NUMBER:Ljava/util/regex/Pattern;

    .line 116
    new-instance v0, Lio/rong/imkit/utils/RongLinkify$1;

    invoke-direct {v0}, Lio/rong/imkit/utils/RongLinkify$1;-><init>()V

    sput-object v0, Lio/rong/imkit/utils/RongLinkify;->sUrlMatchFilter:Landroid/text/util/Linkify$MatchFilter;

    .line 134
    new-instance v0, Lio/rong/imkit/utils/RongLinkify$2;

    invoke-direct {v0}, Lio/rong/imkit/utils/RongLinkify$2;-><init>()V

    sput-object v0, Lio/rong/imkit/utils/RongLinkify;->sPhoneNumberMatchFilter:Landroid/text/util/Linkify$MatchFilter;

    .line 157
    new-instance v0, Lio/rong/imkit/utils/RongLinkify$3;

    invoke-direct {v0}, Lio/rong/imkit/utils/RongLinkify$3;-><init>()V

    sput-object v0, Lio/rong/imkit/utils/RongLinkify;->sPhoneNumberTransformFilter:Landroid/text/util/Linkify$TransformFilter;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final addLinkMovementMethod(Landroid/widget/TextView;)V
    .locals 1

    .line 298
    invoke-virtual {p0}, Landroid/widget/TextView;->getMovementMethod()Landroid/text/method/MovementMethod;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 300
    instance-of v0, v0, Landroid/text/method/LinkMovementMethod;

    if-nez v0, :cond_1

    .line 301
    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getLinksClickable()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 302
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    :cond_1
    return-void
.end method

.method public static final addLinks(Landroid/widget/TextView;Ljava/util/regex/Pattern;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 320
    invoke-static {p0, p1, p2, v0, v0}, Lio/rong/imkit/utils/RongLinkify;->addLinks(Landroid/widget/TextView;Ljava/util/regex/Pattern;Ljava/lang/String;Landroid/text/util/Linkify$MatchFilter;Landroid/text/util/Linkify$TransformFilter;)V

    return-void
.end method

.method public static final addLinks(Landroid/widget/TextView;Ljava/util/regex/Pattern;Ljava/lang/String;Landroid/text/util/Linkify$MatchFilter;Landroid/text/util/Linkify$TransformFilter;)V
    .locals 1

    .line 340
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Landroid/text/SpannableString;->valueOf(Ljava/lang/CharSequence;)Landroid/text/SpannableString;

    move-result-object v0

    .line 342
    invoke-static {v0, p1, p2, p3, p4}, Lio/rong/imkit/utils/RongLinkify;->addLinks(Landroid/text/Spannable;Ljava/util/regex/Pattern;Ljava/lang/String;Landroid/text/util/Linkify$MatchFilter;Landroid/text/util/Linkify$TransformFilter;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 343
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 344
    invoke-static {p0}, Lio/rong/imkit/utils/RongLinkify;->addLinkMovementMethod(Landroid/widget/TextView;)V

    :cond_0
    return-void
.end method

.method public static final addLinks(Landroid/text/Spannable;I)Z
    .locals 10

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 222
    :cond_0
    invoke-interface {p0}, Landroid/text/Spannable;->length()I

    move-result v1

    const-class v2, Landroid/text/style/URLSpan;

    invoke-interface {p0, v0, v1, v2}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/text/style/URLSpan;

    .line 224
    array-length v2, v1

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    :goto_0
    if-ltz v2, :cond_1

    .line 225
    aget-object v4, v1, v2

    invoke-interface {p0, v4}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 228
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    and-int/lit8 v2, p1, 0x1

    if-eqz v2, :cond_2

    .line 231
    sget-object v6, Lio/rong/imkit/utils/RongLinkify;->WEB_URL:Ljava/util/regex/Pattern;

    const-string v2, "http://"

    const-string v4, "https://"

    const-string v5, "rtsp://"

    filled-new-array {v2, v4, v5}, [Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lio/rong/imkit/utils/RongLinkify;->sUrlMatchFilter:Landroid/text/util/Linkify$MatchFilter;

    const/4 v9, 0x0

    move-object v4, v1

    move-object v5, p0

    invoke-static/range {v4 .. v9}, Lio/rong/imkit/utils/RongLinkify;->gatherLinks(Ljava/util/ArrayList;Landroid/text/Spannable;Ljava/util/regex/Pattern;[Ljava/lang/String;Landroid/text/util/Linkify$MatchFilter;Landroid/text/util/Linkify$TransformFilter;)V

    :cond_2
    and-int/lit8 v2, p1, 0x2

    if-eqz v2, :cond_3

    .line 237
    sget-object v6, Landroid/util/Patterns;->EMAIL_ADDRESS:Ljava/util/regex/Pattern;

    const-string v2, "mailto:"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, v1

    move-object v5, p0

    invoke-static/range {v4 .. v9}, Lio/rong/imkit/utils/RongLinkify;->gatherLinks(Ljava/util/ArrayList;Landroid/text/Spannable;Ljava/util/regex/Pattern;[Ljava/lang/String;Landroid/text/util/Linkify$MatchFilter;Landroid/text/util/Linkify$TransformFilter;)V

    :cond_3
    and-int/lit8 v2, p1, 0x4

    if-eqz v2, :cond_4

    .line 243
    sget-object v2, Lio/rong/imkit/utils/RongLinkify;->PHONE_NUMBER:Ljava/util/regex/Pattern;

    invoke-static {v1, p0, v2}, Lio/rong/imkit/utils/RongLinkify;->gatherTelLinks(Ljava/util/ArrayList;Landroid/text/Spannable;Ljava/util/regex/Pattern;)V

    :cond_4
    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_5

    .line 247
    invoke-static {v1, p0}, Lio/rong/imkit/utils/RongLinkify;->gatherMapLinks(Ljava/util/ArrayList;Landroid/text/Spannable;)V

    .line 250
    :cond_5
    invoke-static {v1}, Lio/rong/imkit/utils/RongLinkify;->pruneOverlaps(Ljava/util/ArrayList;)V

    .line 252
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_6

    return v0

    .line 256
    :cond_6
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/utils/RongLinkify$LinkSpec;

    .line 257
    iget-object v1, v0, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->url:Ljava/lang/String;

    iget v2, v0, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->start:I

    iget v0, v0, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->end:I

    invoke-static {v1, v2, v0, p0}, Lio/rong/imkit/utils/RongLinkify;->applyLink(Ljava/lang/String;IILandroid/text/Spannable;)V

    goto :goto_1

    :cond_7
    return v3
.end method

.method public static final addLinks(Landroid/text/Spannable;Ljava/util/regex/Pattern;Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    .line 360
    invoke-static {p0, p1, p2, v0, v0}, Lio/rong/imkit/utils/RongLinkify;->addLinks(Landroid/text/Spannable;Ljava/util/regex/Pattern;Ljava/lang/String;Landroid/text/util/Linkify$MatchFilter;Landroid/text/util/Linkify$TransformFilter;)Z

    move-result p0

    return p0
.end method

.method public static final addLinks(Landroid/text/Spannable;Ljava/util/regex/Pattern;Ljava/lang/String;Landroid/text/util/Linkify$MatchFilter;Landroid/text/util/Linkify$TransformFilter;)Z
    .locals 6

    if-nez p2, :cond_0

    const-string p2, ""

    goto :goto_0

    .line 381
    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    .line 382
    :goto_0
    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 384
    :cond_1
    :goto_1
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 385
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->start()I

    move-result v2

    .line 386
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->end()I

    move-result v3

    const/4 v4, 0x1

    if-eqz p3, :cond_2

    .line 390
    invoke-interface {p3, p0, v2, v3}, Landroid/text/util/Linkify$MatchFilter;->acceptMatch(Ljava/lang/CharSequence;II)Z

    move-result v5

    goto :goto_2

    :cond_2
    const/4 v5, 0x1

    :goto_2
    if-eqz v5, :cond_1

    .line 394
    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    new-array v5, v4, [Ljava/lang/String;

    aput-object p2, v5, v0

    invoke-static {v1, v5, p1, p4}, Lio/rong/imkit/utils/RongLinkify;->makeUrl(Ljava/lang/String;[Ljava/lang/String;Ljava/util/regex/Matcher;Landroid/text/util/Linkify$TransformFilter;)Ljava/lang/String;

    move-result-object v1

    .line 397
    invoke-static {v1, v2, v3, p0}, Lio/rong/imkit/utils/RongLinkify;->applyLink(Ljava/lang/String;IILandroid/text/Spannable;)V

    const/4 v1, 0x1

    goto :goto_1

    :cond_3
    return v1
.end method

.method public static final addLinks(Landroid/widget/TextView;I)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 274
    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 276
    instance-of v2, v1, Landroid/text/Spannable;

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    .line 277
    check-cast v1, Landroid/text/Spannable;

    invoke-static {v1, p1}, Lio/rong/imkit/utils/RongLinkify;->addLinks(Landroid/text/Spannable;I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 278
    invoke-static {p0}, Lio/rong/imkit/utils/RongLinkify;->addLinkMovementMethod(Landroid/widget/TextView;)V

    return v3

    :cond_1
    return v0

    .line 284
    :cond_2
    invoke-static {v1}, Landroid/text/SpannableString;->valueOf(Ljava/lang/CharSequence;)Landroid/text/SpannableString;

    move-result-object v1

    .line 286
    invoke-static {v1, p1}, Lio/rong/imkit/utils/RongLinkify;->addLinks(Landroid/text/Spannable;I)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 287
    invoke-static {p0}, Lio/rong/imkit/utils/RongLinkify;->addLinkMovementMethod(Landroid/widget/TextView;)V

    .line 288
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return v3

    :cond_3
    return v0
.end method

.method private static final applyLink(Ljava/lang/String;IILandroid/text/Spannable;)V
    .locals 1

    .line 406
    new-instance v0, Landroid/text/style/URLSpan;

    invoke-direct {v0, p0}, Landroid/text/style/URLSpan;-><init>(Ljava/lang/String;)V

    const/16 p0, 0x21

    .line 408
    invoke-interface {p3, v0, p1, p2, p0}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    return-void
.end method

.method private static final gatherLinks(Ljava/util/ArrayList;Landroid/text/Spannable;Ljava/util/regex/Pattern;[Ljava/lang/String;Landroid/text/util/Linkify$MatchFilter;Landroid/text/util/Linkify$TransformFilter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lio/rong/imkit/utils/RongLinkify$LinkSpec;",
            ">;",
            "Landroid/text/Spannable;",
            "Ljava/util/regex/Pattern;",
            "[",
            "Ljava/lang/String;",
            "Landroid/text/util/Linkify$MatchFilter;",
            "Landroid/text/util/Linkify$TransformFilter;",
            ")V"
        }
    .end annotation

    .line 444
    invoke-virtual {p2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    .line 446
    :cond_0
    :goto_0
    invoke-virtual {p2}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 447
    invoke-virtual {p2}, Ljava/util/regex/Matcher;->start()I

    move-result v0

    .line 448
    invoke-virtual {p2}, Ljava/util/regex/Matcher;->end()I

    move-result v1

    if-eqz p4, :cond_1

    .line 450
    invoke-interface {p4, p1, v0, v1}, Landroid/text/util/Linkify$MatchFilter;->acceptMatch(Ljava/lang/CharSequence;II)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 451
    :cond_1
    new-instance v2, Lio/rong/imkit/utils/RongLinkify$LinkSpec;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lio/rong/imkit/utils/RongLinkify$LinkSpec;-><init>(Lio/rong/imkit/utils/RongLinkify$1;)V

    const/4 v3, 0x0

    .line 452
    invoke-virtual {p2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p3, p2, p5}, Lio/rong/imkit/utils/RongLinkify;->makeUrl(Ljava/lang/String;[Ljava/lang/String;Ljava/util/regex/Matcher;Landroid/text/util/Linkify$TransformFilter;)Ljava/lang/String;

    move-result-object v3

    .line 454
    iput-object v3, v2, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->url:Ljava/lang/String;

    .line 455
    iput v0, v2, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->start:I

    .line 456
    iput v1, v2, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->end:I

    .line 458
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static final gatherMapLinks(Ljava/util/ArrayList;Landroid/text/Spannable;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lio/rong/imkit/utils/RongLinkify$LinkSpec;",
            ">;",
            "Landroid/text/Spannable;",
            ")V"
        }
    .end annotation

    .line 491
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 496
    :catch_0
    :goto_0
    :try_start_0
    invoke-static {p1}, Landroid/webkit/WebView;->findAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 497
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_0

    goto :goto_1

    .line 503
    :cond_0
    new-instance v3, Lio/rong/imkit/utils/RongLinkify$LinkSpec;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lio/rong/imkit/utils/RongLinkify$LinkSpec;-><init>(Lio/rong/imkit/utils/RongLinkify$1;)V

    .line 504
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v2

    add-int/2addr v2, v0

    .line 507
    iput v2, v3, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->start:I

    add-int/2addr v0, v4

    .line 508
    iput v0, v3, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->end:I

    .line 509
    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    const-string v2, "UTF-8"

    .line 515
    invoke-static {v1, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_1 .. :try_end_1} :catch_1

    .line 520
    :try_start_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "geo:0,0?q="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v3, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->url:Ljava/lang/String;

    .line 521
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    :cond_1
    :goto_1
    return-void
.end method

.method private static final gatherTelLinks(Ljava/util/ArrayList;Landroid/text/Spannable;Ljava/util/regex/Pattern;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lio/rong/imkit/utils/RongLinkify$LinkSpec;",
            ">;",
            "Landroid/text/Spannable;",
            "Ljava/util/regex/Pattern;",
            ")V"
        }
    .end annotation

    .line 475
    invoke-virtual {p2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 476
    :goto_0
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 477
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->start()I

    move-result p2

    .line 478
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->end()I

    move-result v0

    .line 480
    new-instance v1, Lio/rong/imkit/utils/RongLinkify$LinkSpec;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lio/rong/imkit/utils/RongLinkify$LinkSpec;-><init>(Lio/rong/imkit/utils/RongLinkify$1;)V

    .line 481
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "tel:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->url:Ljava/lang/String;

    .line 482
    iput p2, v1, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->start:I

    .line 483
    iput v0, v1, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->end:I

    .line 485
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static final makeUrl(Ljava/lang/String;[Ljava/lang/String;Ljava/util/regex/Matcher;Landroid/text/util/Linkify$TransformFilter;)Ljava/lang/String;
    .locals 7

    if-eqz p3, :cond_0

    .line 414
    invoke-interface {p3, p2, p0}, Landroid/text/util/Linkify$TransformFilter;->transformUrl(Ljava/util/regex/Matcher;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_0
    const/4 p2, 0x0

    const/4 p3, 0x0

    .line 419
    :goto_0
    array-length v0, p1

    const/4 v6, 0x1

    if-ge p3, v0, :cond_2

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 420
    aget-object v3, p1, p3

    const/4 v4, 0x0

    aget-object v0, p1, p3

    .line 421
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    move-object v0, p0

    .line 420
    invoke-virtual/range {v0 .. v5}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 425
    aget-object v3, p1, p3

    const/4 v4, 0x0

    aget-object v0, p1, p3

    .line 426
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    move-object v0, p0

    .line 425
    invoke-virtual/range {v0 .. v5}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v0

    if-nez v0, :cond_3

    .line 427
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v1, p1, p3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p3, p1, p3

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    invoke-virtual {p0, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_1
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_2
    const/4 v6, 0x0

    :cond_3
    :goto_1
    if-nez v6, :cond_4

    .line 435
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object p1, p1, p2

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_4
    return-object p0
.end method

.method private static final pruneOverlaps(Ljava/util/ArrayList;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lio/rong/imkit/utils/RongLinkify$LinkSpec;",
            ">;)V"
        }
    .end annotation

    .line 532
    new-instance v0, Lio/rong/imkit/utils/RongLinkify$4;

    invoke-direct {v0}, Lio/rong/imkit/utils/RongLinkify$4;-><init>()V

    .line 554
    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 556
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    add-int/lit8 v2, v0, -0x1

    if-ge v1, v2, :cond_4

    .line 560
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/utils/RongLinkify$LinkSpec;

    add-int/lit8 v3, v1, 0x1

    .line 561
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/imkit/utils/RongLinkify$LinkSpec;

    .line 564
    iget v5, v2, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->start:I

    iget v6, v4, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->start:I

    if-gt v5, v6, :cond_3

    iget v5, v2, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->end:I

    iget v6, v4, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->start:I

    if-le v5, v6, :cond_3

    .line 565
    iget v5, v4, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->end:I

    iget v6, v2, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->end:I

    const/4 v7, -0x1

    if-gt v5, v6, :cond_0

    :goto_1
    move v2, v3

    goto :goto_2

    .line 567
    :cond_0
    iget v5, v2, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->end:I

    iget v6, v2, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->start:I

    sub-int/2addr v5, v6

    iget v6, v4, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->end:I

    iget v8, v4, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->start:I

    sub-int/2addr v6, v8

    if-le v5, v6, :cond_1

    goto :goto_1

    .line 569
    :cond_1
    iget v5, v2, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->end:I

    iget v2, v2, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->start:I

    sub-int/2addr v5, v2

    iget v2, v4, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->end:I

    iget v4, v4, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->start:I

    sub-int/2addr v2, v4

    if-ge v5, v2, :cond_2

    move v2, v1

    goto :goto_2

    :cond_2
    const/4 v2, -0x1

    :goto_2
    if-eq v2, v7, :cond_3

    .line 574
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_3
    move v1, v3

    goto :goto_0

    :cond_4
    return-void
.end method
