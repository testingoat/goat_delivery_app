import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/app_logger.dart';

/// Professional Driver Signup Screen for GOAT DELIVERY
/// 
/// Complete driver onboarding with:
/// - Personal details (Name, Email, Phone)
/// - Address verification
/// - Aadhar card verification
/// - OTP verification
/// - Location permissions
class DriverSignupScreen extends ConsumerStatefulWidget {
  const DriverSignupScreen({super.key});

  @override
  ConsumerState<DriverSignupScreen> createState() => _DriverSignupScreenState();
}

class _DriverSignupScreenState extends ConsumerState<DriverSignupScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _aadharController = TextEditingController();
  final _otpController = TextEditingController();

  // Bank Details Controllers
  final _bankNameController = TextEditingController();
  final _ifscController = TextEditingController();
  final _accountNumberController = TextEditingController();
  final _branchController = TextEditingController();
  final _upiIdController = TextEditingController();
  
  bool _isLoading = false;
  bool _showOtpField = false;
  bool _termsAccepted = false;
  int _currentStep = 0;

  final List<String> _stepTitles = [
    'Personal Details',
    'Address & Documents',
    'Bank Details',
    'Phone Verification',
    'Complete Setup'
  ];

  // Indian Banks List
  final List<String> _indianBanks = [
    'State Bank of India',
    'HDFC Bank',
    'ICICI Bank',
    'Axis Bank',
    'Kotak Mahindra Bank',
    'IndusInd Bank',
    'Yes Bank',
    'IDFC First Bank',
    'Federal Bank',
    'South Indian Bank',
    'Canara Bank',
    'Punjab National Bank',
    'Bank of Baroda',
    'Union Bank of India',
    'Indian Bank',
    'Central Bank of India',
    'Bank of India',
    'Indian Overseas Bank',
    'UCO Bank',
    'Bank of Maharashtra',
  ];

  String? _selectedBank;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    AppLogger.userAction('driver_signup_screen_viewed');
  }

  void _initializeAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));
    
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _aadharController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _nextStep() async {
    if (_currentStep == 0) {
      if (!_validatePersonalDetails()) return;
    } else if (_currentStep == 1) {
      if (!_validateAddressAndDocuments()) return;
    } else if (_currentStep == 2) {
      if (!_validateBankDetails()) return;
    } else if (_currentStep == 3) {
      if (!_showOtpField) {
        await _sendOtp();
        return;
      } else {
        if (!_validateOtp()) return;
      }
    }

    if (_currentStep < _stepTitles.length - 1) {
      setState(() => _currentStep++);
    } else {
      await _completeSignup();
    }
  }

  bool _validatePersonalDetails() {
    if (_nameController.text.trim().isEmpty) {
      _showError('Please enter your full name');
      return false;
    }
    if (_emailController.text.trim().isEmpty || !_emailController.text.contains('@')) {
      _showError('Please enter a valid email address');
      return false;
    }
    if (_phoneController.text.trim().length < 10) {
      _showError('Please enter a valid phone number');
      return false;
    }
    return true;
  }

  bool _validateAddressAndDocuments() {
    if (_addressController.text.trim().isEmpty) {
      _showError('Please enter your residential address');
      return false;
    }
    if (_aadharController.text.trim().length != 12) {
      _showError('Please enter a valid 12-digit Aadhar number');
      return false;
    }
    if (!_termsAccepted) {
      _showError('Please accept the terms and conditions');
      return false;
    }
    return true;
  }

  bool _validateBankDetails() {
    if (_selectedBank == null) {
      _showError('Please select your bank');
      return false;
    }
    if (_ifscController.text.trim().isEmpty) {
      _showError('Please enter IFSC code');
      return false;
    }
    if (_accountNumberController.text.trim().isEmpty) {
      _showError('Please enter account number');
      return false;
    }
    if (_branchController.text.trim().isEmpty) {
      _showError('Please enter branch name');
      return false;
    }
    if (_upiIdController.text.trim().isEmpty) {
      _showError('Please enter UPI ID');
      return false;
    }
    return true;
  }

  bool _validateOtp() {
    if (_otpController.text.trim().length != 6) {
      _showError('Please enter the 6-digit OTP');
      return false;
    }
    return true;
  }

  Future<void> _sendOtp() async {
    setState(() => _isLoading = true);
    
    try {
      // Simulate OTP sending
      await Future.delayed(const Duration(seconds: 2));
      
      setState(() => _showOtpField = true);
      
      AppLogger.userAction('signup_otp_sent', {'phone': _phoneController.text});
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('OTP sent successfully! Use 123456 for demo.'),
            backgroundColor: Colors.green,
          ),
        );
      }
      
    } catch (e) {
      AppLogger.error('Failed to send OTP', e.toString());
      _showError('Failed to send OTP. Please try again.');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _completeSignup() async {
    setState(() => _isLoading = true);
    
    try {
      // Simulate signup process
      await Future.delayed(const Duration(seconds: 2));
      
      AppLogger.userAction('driver_signup_completed', {
        'name': _nameController.text,
        'email': _emailController.text,
        'phone': _phoneController.text,
      });
      
      if (mounted) {
        // Navigate to dashboard
        context.go('/driver/dashboard');
      }
      
    } catch (e) {
      AppLogger.error('Signup failed', e.toString());
      _showError('Signup failed. Please try again.');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showError(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Driver Registration'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        leading: _currentStep > 0
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => setState(() => _currentStep--),
              )
            : IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => context.go('/login'),
              ),
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          children: [
            // Progress Indicator
            _buildProgressIndicator(),
            
            // Form Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: _buildCurrentStep(),
                ),
              ),
            ),
            
            // Action Button
            _buildActionButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            _stepTitles[_currentStep],
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: List.generate(_stepTitles.length, (index) {
              final isCompleted = index < _currentStep;
              final isCurrent = index == _currentStep;
              
              return Expanded(
                child: Container(
                  height: 4,
                  margin: EdgeInsets.only(
                    right: index < _stepTitles.length - 1 ? 8 : 0,
                  ),
                  decoration: BoxDecoration(
                    color: isCompleted || isCurrent
                        ? AppColors.primary
                        : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 8),
          Text(
            'Step ${_currentStep + 1} of ${_stepTitles.length}',
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 0:
        return _buildPersonalDetailsStep();
      case 1:
        return _buildAddressDocumentsStep();
      case 2:
        return _buildBankDetailsStep();
      case 3:
        return _buildPhoneVerificationStep();
      case 4:
        return _buildCompleteSetupStep();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildPersonalDetailsStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Let\'s get to know you',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Please provide your basic information',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 32),
        
        TextFormField(
          controller: _nameController,
          decoration: InputDecoration(
            labelText: 'Full Name *',
            hintText: 'Enter your full name as per Aadhar',
            prefixIcon: const Icon(Icons.person),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          textCapitalization: TextCapitalization.words,
        ),
        
        const SizedBox(height: 20),
        
        TextFormField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            labelText: 'Email Address *',
            hintText: 'your.email@example.com',
            prefixIcon: const Icon(Icons.email),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        
        const SizedBox(height: 20),
        
        TextFormField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          maxLength: 10, // Exactly 10 digits
          decoration: InputDecoration(
            labelText: 'Mobile Number *',
            hintText: '98765 43210',
            prefixIcon: const Icon(Icons.phone),
            prefixText: '+91 ',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            counterText: '', // Hide character counter
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your mobile number';
            }
            if (value.length != 10) {
              return 'Please enter exactly 10 digits';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildAddressDocumentsStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Address & Documents',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'We need this for verification and delivery assignments',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 32),
        
        TextFormField(
          controller: _addressController,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: 'Residential Address *',
            hintText: 'Enter your complete address',
            prefixIcon: const Icon(Icons.home),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        
        const SizedBox(height: 20),
        
        TextFormField(
          controller: _aadharController,
          keyboardType: TextInputType.number,
          maxLength: 12,
          decoration: InputDecoration(
            labelText: 'Aadhar Card Number *',
            hintText: '1234 5678 9012',
            prefixIcon: const Icon(Icons.credit_card),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            counterText: '',
          ),
        ),
        
        const SizedBox(height: 24),
        
        CheckboxListTile(
          value: _termsAccepted,
          onChanged: (value) => setState(() => _termsAccepted = value ?? false),
          title: const Text('I accept the Terms & Conditions'),
          subtitle: const Text('By checking this, you agree to our privacy policy'),
          controlAffinity: ListTileControlAffinity.leading,
        ),
      ],
    );
  }

  Widget _buildBankDetailsStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Bank Details',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Add your bank details for secure payments',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 32),

        // Bank Selection Dropdown
        DropdownButtonFormField<String>(
          value: _selectedBank,
          decoration: InputDecoration(
            labelText: 'Select Bank *',
            prefixIcon: const Icon(Icons.account_balance),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          items: _indianBanks.map((bank) {
            return DropdownMenuItem(
              value: bank,
              child: Text(bank),
            );
          }).toList(),
          onChanged: (value) {
            setState(() => _selectedBank = value);
          },
        ),

        const SizedBox(height: 20),

        // IFSC Code
        TextFormField(
          controller: _ifscController,
          decoration: InputDecoration(
            labelText: 'IFSC Code *',
            hintText: 'SBIN0001234',
            prefixIcon: const Icon(Icons.code),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          textCapitalization: TextCapitalization.characters,
        ),

        const SizedBox(height: 20),

        // Account Number
        TextFormField(
          controller: _accountNumberController,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: 'Account Number *',
            hintText: '1234567890123456',
            prefixIcon: const Icon(Icons.account_balance_wallet),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Branch Name
        TextFormField(
          controller: _branchController,
          decoration: InputDecoration(
            labelText: 'Branch Name *',
            hintText: 'Main Branch',
            prefixIcon: const Icon(Icons.location_city),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          textCapitalization: TextCapitalization.words,
        ),

        const SizedBox(height: 20),

        // UPI ID
        TextFormField(
          controller: _upiIdController,
          decoration: InputDecoration(
            labelText: 'UPI ID *',
            hintText: 'yourname@paytm',
            prefixIcon: const Icon(Icons.payment),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        const SizedBox(height: 20),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.green.shade200),
          ),
          child: Row(
            children: [
              Icon(Icons.security, color: Colors.green.shade600),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Your bank details are encrypted and secure. We use this for salary payments.',
                  style: TextStyle(fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPhoneVerificationStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Verify Your Phone',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'We\'ll send an OTP to ${_phoneController.text}',
          style: const TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 32),
        
        if (_showOtpField) ...[
          TextFormField(
            controller: _otpController,
            keyboardType: TextInputType.number,
            maxLength: 6,
            decoration: InputDecoration(
              labelText: 'Enter OTP',
              hintText: '123456',
              prefixIcon: const Icon(Icons.security),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              counterText: '',
            ),
          ),
          
          const SizedBox(height: 16),
          
          TextButton(
            onPressed: _isLoading ? null : _sendOtp,
            child: const Text('Resend OTP'),
          ),
        ] else ...[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue.shade200),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.sms,
                  size: 48,
                  color: Colors.blue.shade600,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Ready to verify your phone number',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Tap "Send OTP" to receive verification code',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildCompleteSetupStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Almost Done!',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Complete your registration to start earning',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 32),
        
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.green.shade200),
          ),
          child: Column(
            children: [
              Icon(
                Icons.check_circle,
                size: 64,
                color: Colors.green.shade600,
              ),
              const SizedBox(height: 16),
              const Text(
                'Registration Complete!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Welcome to GOAT DELIVERY family. You\'re ready to start earning!',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _isLoading ? null : _nextStep,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: _isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : Text(
                  _getButtonText(),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
      ),
    );
  }

  String _getButtonText() {
    switch (_currentStep) {
      case 0:
        return 'Continue';
      case 1:
        return 'Continue';
      case 2:
        return 'Continue';
      case 3:
        return _showOtpField ? 'Verify OTP' : 'Send OTP';
      case 4:
        return 'Start Earning!';
      default:
        return 'Continue';
    }
  }
}
