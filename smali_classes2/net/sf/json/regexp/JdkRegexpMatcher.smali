.class public Lnet/sf/json/regexp/JdkRegexpMatcher;
.super Ljava/lang/Object;
.source "JdkRegexpMatcher.java"

# interfaces
.implements Lnet/sf/json/regexp/RegexpMatcher;


# instance fields
.field private final pattern:Ljava/util/regex/Pattern;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, p1, v0}, Lnet/sf/json/regexp/JdkRegexpMatcher;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_0

    const/16 p2, 0x8

    .line 36
    invoke-static {p1, p2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object p1

    iput-object p1, p0, Lnet/sf/json/regexp/JdkRegexpMatcher;->pattern:Ljava/util/regex/Pattern;

    goto :goto_0

    .line 38
    :cond_0
    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    iput-object p1, p0, Lnet/sf/json/regexp/JdkRegexpMatcher;->pattern:Ljava/util/regex/Pattern;

    :goto_0
    return-void
.end method


# virtual methods
.method public getGroupIfMatches(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lnet/sf/json/regexp/JdkRegexpMatcher;->pattern:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 44
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 45
    invoke-virtual {p1, p2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, ""

    return-object p1
.end method

.method public matches(Ljava/lang/String;)Z
    .locals 1

    .line 51
    iget-object v0, p0, Lnet/sf/json/regexp/JdkRegexpMatcher;->pattern:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result p1

    return p1
.end method
